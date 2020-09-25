From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.ghc8102Binary: fix extra inputs, fix ofborg eval
Date: Fri, 25 Sep 2020 22:21:47 +0000
Message-ID: <98808.c699185205@nixpkgs.nixlore.dev>
In-Reply-To: <98808@nixpkgs.nixlore.dev>
References: <98808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98808#issuecomment-699185205
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg now passes locally:
```
[15:14:22] jon@nixos ~/projects/nixpkgs (master)
$ GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
[15:17:09] jon@nixos ~/projects/nixpkgs (master)
```
