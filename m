From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbluray: 1.3.2 -> 1.3.4
Date: Fri, 06 Jan 2023 14:10:13 +0000
Message-ID: <208681.rc1063463860@nixpkgs.nixlore.dev>
In-Reply-To: <208681.patch.7789eab44f0b@nixpkgs.nixlore.dev>
References: <208681@nixpkgs.nixlore.dev> <208681.patch.7789eab44f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208681#discussion_r1063463860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
> @@ -11,27 +11,13 @@
> [...]
>      url = "https://get.videolan.org/libbluray/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-RWgU258Hwe7N736ED8uyCXbvgU34dUKL+4Hs9FhR8XA=";
> +    hash = "sha256-R4/9aKD13ejvbKmJt/A1taCiLFmRQuXNP/ewO76+Xys=";
>    };
>  
> -  patches = [
> -    ./BDJ-JARFILE-path.patch
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
