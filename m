From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 20:00:48 +0000
Message-ID: <247909.rc1295053429@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295053429
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41731,4 +41733,6 @@ with pkgs;
>    gitrs = callPackage ../tools/misc/gitrs { };
>  
>    wttrbar = callPackage ../applications/misc/wttrbar { };
> +
> +  ragnarwm = callPackage ../applications/window-managers/ragnarwm {};

It's preferred to put the attribute… *somewhere* in this mess that isn't the very start/end of the file, to avoid conflicts.

Since this is inspired by it, maybe search for `dwm` and scroll down the list from there until you find a ~ alphabetically-correct spot for it. Between `qemacs` and `rime-cli` maybe?
