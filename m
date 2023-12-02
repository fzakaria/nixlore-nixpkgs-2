From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Release_Schedule?=
Date: Sat, 02 Dec 2023 11:40:06 +0000
Message-ID: <258640.c1837127727@nixpkgs.nixlore.dev>
In-Reply-To: <258640@nixpkgs.nixlore.dev>
References: <258640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258640#issuecomment-1837127727
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where can I find the instructions to upgrade from nixos 23.05 to 23.11

Also should I just remove the code that I was using to install some packages from the previous unstable aka 23.11

>sample from my `configuration.nix`
```nix
{ config, pkgs, lib, ... }:
let 
  sources = import ./nix/sources.nix;
  lanzaboote = import sources.lanzaboote;
    
  unstable = import
    (builtins.fetchTarball https://github.com/nixos/nixpkgs/tarball/master)
    # reuse the current configuration
    { config = config.nixpkgs.config; };
in
{
...
}
```
