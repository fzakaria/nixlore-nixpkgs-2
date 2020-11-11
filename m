From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] python39Packages: recurseintoAttrs for package set
Date: Wed, 11 Nov 2020 02:01:39 +0000
Message-ID: <103360.c725079632@nixpkgs.nixlore.dev>
In-Reply-To: <103360@nixpkgs.nixlore.dev>
References: <103360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103360#issuecomment-725079632
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg completes locally now:
```
[17:54:09] jon@nixos ~/projects/nixpkgs (python39)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true --show-trace > out-paths
[18:01:15] jon@nixos ~/projects/nixpkgs (python39)
```
