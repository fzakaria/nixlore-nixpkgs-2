From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Tue, 20 Apr 2021 23:10:28 +0000
Message-ID: <119996.c823659392@nixpkgs.nixlore.dev>
In-Reply-To: <119996@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#issuecomment-823659392
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119996` at ccd4be6e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- sasquatch

--------

Result of `nixpkgs-review pr 119996` at ccd4be6e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- sasquatch

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/filesystems/sasquatch/default.nix:44:15:
```
   |
44 |   patches = [ patch ];
   |               ^
```
