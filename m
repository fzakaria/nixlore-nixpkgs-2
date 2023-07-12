From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Wed, 12 Jul 2023 20:20:47 +0000
Message-ID: <236274.rc1261685375@nixpkgs.nixlore.dev>
In-Reply-To: <236274.rc1260316522@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.rc1260316522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1261685375
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +clang15Stdenv.mkDerivation {
> +  pname = "OpenSYCL";
> +  version = "0.9.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenSYCL";
> +    repo = "OpenSYCL";
> +    rev = "v0.9.4";

needed to add rec too to access version
