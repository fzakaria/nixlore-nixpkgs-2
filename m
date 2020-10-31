From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linux: add flavor metadata
Date: Sat, 31 Oct 2020 05:09:51 +0000
Message-ID: <102208.c719885909@nixpkgs.nixlore.dev>
In-Reply-To: <102208@nixpkgs.nixlore.dev>
References: <102208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102208#issuecomment-719885909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran ofborg locally

```
[22:06:39] jon@nixos ~/projects/nixpkgs (backport-linux-flavor)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
[22:09:27] jon@nixos ~/projects/nixpkgs (backport-linux-flavor)
```
