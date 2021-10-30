From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Sat, 30 Oct 2021 16:42:17 +0000
Message-ID: <143648.c955453408@nixpkgs.nixlore.dev>
In-Reply-To: <143648@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#issuecomment-955453408
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of nix-review on NixOS x86_64:
> 
> ```
> 3 packages blacklisted:
> tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test tests.trivial
> 
> 28 packages built:
> acme-sh autofs5 bashSnippets bind blueberry check-wmiplus cinnamon.cinnamon-common cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver cinnamon.cinnamon-session cinnamon.cjs cinnamon.nemo cinnamon.warpinator cinnamon.xapps cinnamon.xviewer dig dwm-status host inxi monitoring-plugins nmapsi4 python38Packages.xapp python39Packages.xapp sssd testssl twa xed-editor xplayer
> ```

Looks about right. Most of these are because of the change needed in bind.
