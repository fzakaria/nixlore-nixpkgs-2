From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nrfutil and dependencies.
Date: Thu, 28 Jul 2022 22:25:10 +0000
Message-ID: <180075.rc932725449@nixpkgs.nixlore.dev>
In-Reply-To: <180075.rc932695767@nixpkgs.nixlore.dev>
References: <180075@nixpkgs.nixlore.dev> <180075.rc932695767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180075#discussion_r932725449
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
> @@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1609x17sbfi668jfwyvnfk9z29w6cgzvgv67xcpvpx5jv0czpcdj";
>    };
>  
> +  patches = [
> +     # Fix build with GCC 11
> +    (fetchpatch {
> +      url = "https://github.com/NordicSemiconductor/pc-ble-driver/commit/37258e65bdbcd0b4369ae448faf650dd181816ec.patch";

Actually nevermind, let's get this moving..
