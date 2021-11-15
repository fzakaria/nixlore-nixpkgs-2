From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.8.1 -> 5.9.4
Date: Mon, 15 Nov 2021 21:02:43 +0000
Message-ID: <142522.rc749678991@nixpkgs.nixlore.dev>
In-Reply-To: <142522.patch.d13480917ae9@nixpkgs.nixlore.dev>
References: <142522@nixpkgs.nixlore.dev> <142522.patch.d13480917ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142522#discussion_r749678991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -40,19 +40,6 @@ stdenv.mkDerivation rec {
>      ./ext_auth-path.patch
>      ./firewall_defaults.patch
>      ./updown-path.patch
> -
> -    # Don't use etc/dbus-1/system.d
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
