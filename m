From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 17:30:33 +0000
Message-ID: <115011.rc593934356@nixpkgs.nixlore.dev>
In-Reply-To: <115011.rc593917048@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.rc593917048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r593934356
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -25,16 +25,11 @@ crystal.buildCrystalPackage rec {
>    lockFile = ./shard.lock;
>  
>    installPhase = ''

If you want `nix-shell -p kakoune.cr` and have the shipped commands in your path yes.

Otherwise, Nix users will need to enter the following commands:

``` sh
kcr install commands
kcr install desktop
```
