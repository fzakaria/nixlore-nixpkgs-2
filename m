From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Tue, 23 Nov 2021 22:03:18 +0000
Message-ID: <146557.c977207911@nixpkgs.nixlore.dev>
In-Reply-To: <146557@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#issuecomment-977207911
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review fails with 
```
error: anonymous function at /home/symphorien/.cache/nixpkgs-review/pr-146557/nixpkgs/pkgs/games/mindustry/default.nix:1:1 called with unexpected argument 'jdk'

       at /home/symphorien/.cache/nixpkgs-review/pr-146557/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
(use '--show-trace' to show detailed location information)
```
