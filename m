From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.20.4 -> 1.20.6
Date: Sun, 05 Mar 2023 13:37:21 +0000
Message-ID: <219684.rc1125668317@nixpkgs.nixlore.dev>
In-Reply-To: <219684.rc1125666540@nixpkgs.nixlore.dev>
References: <219684@nixpkgs.nixlore.dev> <219684.rc1125666540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219684#discussion_r1125668317
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
> @@ -74,6 +68,7 @@ stdenv.mkDerivation rec {
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"
>      "-Dvapi=true"
> +    "-Dexamples=false"

The flag also prevents examples from being installed to `$out/share`. The patch just stops an attempt on creating an empty directory in `/etc`.
