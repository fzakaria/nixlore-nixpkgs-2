From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-import: fix tests
Date: Fri, 30 Apr 2021 16:04:13 +0000
Message-ID: <121287.c830197762@nixpkgs.nixlore.dev>
In-Reply-To: <121287@nixpkgs.nixlore.dev>
References: <121287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121287#issuecomment-830197762
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121287` at 93507828 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- gnome-passwordsafe

  4 packages built successfully:

- passExtensions.pass-import
- python38Packages.pykeepass
- python39Packages.pykeepass
- qutebrowser

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pass/extensions/import.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 121287` at 93507828 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- gnome-passwordsafe
- passExtensions.pass-import
- python38Packages.pykeepass
- python39Packages.pykeepass
- qutebrowser

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/security/pass/extensions/import.nix:21:5:
```
   |
21 |     (fetchpatch {
   |     ^
```
