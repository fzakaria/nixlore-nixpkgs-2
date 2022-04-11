From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Mon, 11 Apr 2022 20:46:30 +0000
Message-ID: <142772.rc847722412@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r847722412
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "zfp";
> +  version = "0.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "LLNL";
> +    repo = "zfp";
> +    rev = version;
> +    sha256 = "19ycflz35qsrzfcvxdyy0mgbykfghfi9y5v684jb4awjp7nf562c";

nit: would be preferable to use hash instead of sha256. not a big deal tho
