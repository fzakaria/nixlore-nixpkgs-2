From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efficient-compression-tool: init at 0.9.1
Date: Tue, 26 Apr 2022 07:48:31 +0000
Message-ID: <170014.rc858391423@nixpkgs.nixlore.dev>
In-Reply-To: <170014.rc858111800@nixpkgs.nixlore.dev>
References: <170014@nixpkgs.nixlore.dev> <170014.rc858111800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170014#discussion_r858391423
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/efficient-compression-tool/default.nix b/pkgs/tools/compression/efficient-compression-tool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "fhanau";
> +    repo = "Efficient-Compression-Tool";
> +    rev = "v${version}";
> +    sha256 = "sha256-IHqIKVUvis9LtxFAQz7ItBHZ+BxxWD1VKiNmlTV+UyI=";
> +    fetchSubmodules = true;

I am not sure this is possible: the package uses a customised build of `libpng` (see `pngusr.h`).
