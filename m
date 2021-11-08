From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.44 -> 0.45; iwd: 1.17 -> 1.19
Date: Mon, 08 Nov 2021 15:17:13 +0000
Message-ID: <145070.rc744823701@nixpkgs.nixlore.dev>
In-Reply-To: <145070.patch.a61fcbb3473a@nixpkgs.nixlore.dev>
References: <145070@nixpkgs.nixlore.dev> <145070.patch.a61fcbb3473a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145070#discussion_r744823701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -57,14 +57,6 @@ stdenv.mkDerivation rec {
>      "--with-systemd-networkdir=${placeholder "out"}/lib/systemd/network/"
>    ];
>  
> -  patches = [
> -    # Fix failure in test-eapol. Remove when bumping to 1.18
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
