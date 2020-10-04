From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: fix build, ape: fix inheritance
Date: Sun, 04 Oct 2020 16:10:25 +0000
Message-ID: <99571.c703277768@nixpkgs.nixlore.dev>
In-Reply-To: <99571@nixpkgs.nixlore.dev>
References: <99571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99571#issuecomment-703277768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran ofborg checkMeta locally:
```
[09:06:42] jon@nixos ~/projects/nixpkgs (fix-lexicon)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
[09:09:37] jon@nixos ~/projects/nixpkgs (fix-lexicon)
```
NOTE: takes >=20GB of RAM to execute that now
