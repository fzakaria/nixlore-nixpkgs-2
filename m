From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.5.1_=E2=86=92_1.5.3?=
Date: Wed, 09 Dec 2020 00:35:24 +0000
Message-ID: <106352.rc538914225@nixpkgs.nixlore.dev>
In-Reply-To: <106352.patch.113a866cac32@nixpkgs.nixlore.dev>
References: <106352@nixpkgs.nixlore.dev> <106352.patch.113a866cac32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106352#discussion_r538914225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -119,12 +118,6 @@ let
>          # Needs a different set of modules than po/make-images.
>          inherit installedTestsPython;
>        })
> -
> -      # Skip tests requiring network.
> -      (fetchpatch {

Can fetchpatch be removed from inputs?
