From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Mon, 23 Nov 2020 16:32:53 +0000
Message-ID: <104405.c732275102@nixpkgs.nixlore.dev>
In-Reply-To: <104405@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#issuecomment-732275102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build ceph, and ofborg ran successfully locally

```
[08:27:33] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true --show-trace > out-paths
[08:30:46] jon@nixos ~/projects/nixpkgs (fix-jaraco-pkgs)
```
