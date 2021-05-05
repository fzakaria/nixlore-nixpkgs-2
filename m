From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presage: init at 0.9.1
Date: Wed, 05 May 2021 23:47:12 +0000
Message-ID: <121857.c833119560@nixpkgs.nixlore.dev>
In-Reply-To: <121857@nixpkgs.nixlore.dev>
References: <121857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121857#issuecomment-833119560
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121857` at b9aab14b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- presage

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/presage/default.nix:30:5:
```
   |
30 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `ncurses`.
Near pkgs/development/libraries/presage/default.nix:13:3:
```
   |
13 | , ncurses
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/presage/default.nix:34:5:
```
   |
34 |     ./fixed-cppunit-detection.patch
   |     ^
```
