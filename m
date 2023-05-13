From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Osmocom: network in the box
Date: Sat, 13 May 2023 08:22:54 +0000
Message-ID: <227131.c1546595386@nixpkgs.nixlore.dev>
In-Reply-To: <227131@nixpkgs.nixlore.dev>
References: <227131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227131#issuecomment-1546595386
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh pretty nice
getting an error though:

```
error: attribute 'libosmo-netif' already defined at /home/lass/.cache/nixpkgs-review/pr-227131/nixpkgs/pkgs/top-level/all-packages.nix:22169:3

       at /home/lass/.cache/nixpkgs-review/pr-227131/nixpkgs/pkgs/top-level/all-packages.nix:22175:3:

        22174|
        22175|   libosmo-netif = callPackage ../development/libraries/libosmo-netif { };
             |   ^
        22176|
```
