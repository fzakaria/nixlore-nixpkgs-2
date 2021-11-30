From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2 - 2.8.4 -> 2.9.4
Date: Tue, 30 Nov 2021 19:58:54 +0000
Message-ID: <147606.rc759615765@nixpkgs.nixlore.dev>
In-Reply-To: <147606.patch.5750281892f2@nixpkgs.nixlore.dev>
References: <147606@nixpkgs.nixlore.dev> <147606.patch.5750281892f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147606#discussion_r759615765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
> @@ -37,17 +37,11 @@ stdenv.mkDerivation rec {
>          xfsprogs ntfs3g parted util-linux
>        ];
>      })
> -
> -    # Fix tests: https://github.com/storaged-project/udisks/issues/724
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
