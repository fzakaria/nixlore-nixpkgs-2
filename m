From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.drumstick: 2.1.1 -> 2.2.0
Date: Tue, 11 May 2021 12:20:05 +0000
Message-ID: <122570.c838378536@nixpkgs.nixlore.dev>
In-Reply-To: <122570@nixpkgs.nixlore.dev>
References: <122570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122570#issuecomment-838378536
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122570` at 9c78f4d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.minuet

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

--------

Result of `nixpkgs-review pr 122570` at 9c78f4d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.minuet

  7 packages built successfully:

- kmetronome
- libsForQt5.drumstick (libsForQt515.drumstick ,plasma5Packages.drumstick)
- libsForQt5.minuet (libsForQt515.minuet ,plasma5Packages.minuet)
- libsForQt512.drumstick
- libsForQt514.drumstick
- libsForQt514.minuet
- vmpk

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/drumstick/default.nix:16:5:
```
   |
16 |     ./drumstick-plugins.patch
   |     ^
```
