From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Sat, 23 Oct 2021 20:15:37 +0000
Message-ID: <141212.rc735009822@nixpkgs.nixlore.dev>
In-Reply-To: <141212.rc734735876@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.rc734735876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r735009822
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "tinygo-org";
> -    repo = "tinygo";
> +    repo = pname;
>      rev = "v${version}";
> -    sha256 = "063aszbsnr0myq56kms1slmrfs7m4nmg0zgh2p66lxdsifrfly7j";
> +    sha256 = "sha256-eq1rWUVpEFRKBXbVOtYBMMYj9IMD/LeQxV7o/V2LT1s=";
>      fetchSubmodules = true;

`tinygo` got support for vendorized go modules with version 0.17.0. We no longer need this.
