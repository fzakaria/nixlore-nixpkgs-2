From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Sat, 08 Jan 2022 11:30:47 +0000
Message-ID: <146451.c1007964979@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1007964979
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukegb :
```
{ config, lib, pkgs, modulesPath, ... }:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/hardened.nix")
  ];

```
