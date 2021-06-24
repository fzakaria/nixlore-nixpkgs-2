From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 5.6.1 -> 5.7.1
Date: Thu, 24 Jun 2021 17:54:54 +0000
Message-ID: <128002.c867838982@nixpkgs.nixlore.dev>
In-Reply-To: <128002@nixpkgs.nixlore.dev>
References: <128002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128002#issuecomment-867838982
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128002` at 0ed81a62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kbfs
- keybase

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/keybase/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/security/keybase/default.nix:32:3:
```
   |
32 |   buildFlags = [ "-tags production" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 128002` at 0ed81a62 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kbfs
- keybase

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/keybase/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/tools/security/keybase/default.nix:32:3:
```
   |
32 |   buildFlags = [ "-tags production" ];
   |   ^
```
