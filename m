From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kwallet pam fix
Date: Sat, 07 Nov 2020 18:25:00 +0000
Message-ID: <103080.rc519204209@nixpkgs.nixlore.dev>
In-Reply-To: <103080.rc519189714@nixpkgs.nixlore.dev>
References: <103080@nixpkgs.nixlore.dev> <103080.rc519189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103080#discussion_r519204209
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -2,10 +2,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "linux-pam";
> -  version = "1.3.1";
> +  version = "1.4.0";
>  
>    src = fetchurl {
> -    url    = "https://github.com/linux-pam/linux-pam/releases/download/v1.3.1/Linux-PAM-${version}.tar.xz";
> +    url    = "https://github.com/linux-pam/linux-pam/releases/download/v1.4.0/Linux-PAM-${version}.tar.xz";

Seems like replacing fetchurl by fetchFromGitHub somehow breaks the build.
