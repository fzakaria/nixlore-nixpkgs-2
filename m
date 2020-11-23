From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amoeba: fix build
Date: Mon, 23 Nov 2020 15:01:00 +0000
Message-ID: <104416.c732216202@nixpkgs.nixlore.dev>
In-Reply-To: <104416@nixpkgs.nixlore.dev>
References: <104416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104416#issuecomment-732216202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran ofborg locally, no errors
```
[06:54:25] jon@nixos ~/projects/nixpkgs (fix-amoeba)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true --show-trace > out-paths
[06:57:50] jon@nixos ~/projects/nixpkgs (fix-amoeba)
```
