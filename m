From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.29.2-02 -> 3.30.0-01
Date: Fri, 12 Mar 2021 08:14:06 +0000
Message-ID: <116028.c797315751@nixpkgs.nixlore.dev>
In-Reply-To: <116028@nixpkgs.nixlore.dev>
References: <116028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116028#issuecomment-797315751
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116028` at 87d00e5e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nexus <https://gist.github.com/e4d742a79ea434d9a05a1bd9ad0dd66b>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/repository-managers/nexus/default.nix:18:15:
```
   |
18 |   patches = [ ./nexus-bin.patch ./nexus-vm-opts.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/repository-managers/nexus/default.nix:18:33:
```
   |
18 |   patches = [ ./nexus-bin.patch ./nexus-vm-opts.patch ];
   |                                 ^
```
