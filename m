From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 2.0 -> 2.1
Date: Thu, 22 Jun 2023 21:38:12 +0000
Message-ID: <239217.rc1239054575@nixpkgs.nixlore.dev>
In-Reply-To: <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
References: <239217@nixpkgs.nixlore.dev> <239217.patch.65dc76518a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239217#discussion_r1239054575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -31,24 +31,15 @@ stdenv.mkDerivation rec {
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-PWH+XLKraFfjXovnZpREXBaQVyOyP8yIMYDMiF6ddXg=";
> +    sha256 = "sha256-M5zOKwqQ0y70gsI+c0Or7hUzz4fH/8DqcOeKq4Vryc4=";
>    };
>  
> -  # Remove in the next patch release
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
