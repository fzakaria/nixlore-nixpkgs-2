From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Fix texinfo, ofborg, hydra
Date: Thu, 08 Oct 2020 05:28:58 +0000
Message-ID: <100003.c705338783@nixpkgs.nixlore.dev>
In-Reply-To: <100003@nixpkgs.nixlore.dev>
References: <100003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100003#issuecomment-705338783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to do an ofborg eval locally:
```
[22:25:46] jon@nixos ~/projects/nixpkgs (fix-staging-next-texinfo)
$ GC_INITIAL_HEAP_SIZE=16g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths
[22:28:42] jon@nixos ~/projects/nixpkgs (fix-staging-next-texinfo)
```
