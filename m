From: "maj0e" <maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Tue, 13 Sep 2022 20:36:20 +0000
Message-ID: <180325.c1245929509@nixpkgs.nixlore.dev>
In-Reply-To: <180325@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#issuecomment-1245929509
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build --pure ./ -A pkgsStatic.cctz
error: Function called without required argument "Foundation" at /home/markus/Daten/Projekte/Server/nixpkgs/pkgs/development/libraries/cctz/default.nix:1
```
I get an error, when testing locally.
