From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Wed, 13 Apr 2022 22:09:20 +0000
Message-ID: <168194.c1098531961@nixpkgs.nixlore.dev>
In-Reply-To: <168194@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#issuecomment-1098531961
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot rebuild my system since this was merged, previous commit builds fine tho.

```
error: attribute 'utils' missing

       at /home/systems/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome.nix:459:9:

          458|         with pkgs.gnome;
          459|         lib.utils.removePackagesByName
             |         ^
          460|           ([
(use '--show-trace' to show detailed location information)
```
