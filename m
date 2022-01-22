From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.2 -> 4.3.1
Date: Sat, 22 Jan 2022 19:05:05 +0000
Message-ID: <156183.rc790174923@nixpkgs.nixlore.dev>
In-Reply-To: <156183.patch.a3354b61b699@nixpkgs.nixlore.dev>
References: <156183@nixpkgs.nixlore.dev> <156183.patch.a3354b61b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156183#discussion_r790174923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -57,21 +57,14 @@ in buildPythonApplication rec {
>        inherit libfakeXinerama;
>      })
>      ./fix-41106.patch  # https://github.com/NixOS/nixpkgs/issues/41106
> -    # Xorg won't start without. Remove on next version!
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
