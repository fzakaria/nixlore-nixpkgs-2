From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: fix security vulnerability
Date: Sat, 13 Mar 2021 22:26:52 +0000
Message-ID: <116250.c798795304@nixpkgs.nixlore.dev>
In-Reply-To: <116250@nixpkgs.nixlore.dev>
References: <116250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116250#issuecomment-798795304
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116250` at 383a884f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ipmitool <https://gist.github.com/91c35dfa6b41da0da5340fb805592c6d>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/system/ipmitool/default.nix:16:5:
```
   |
16 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 116250` at 383a884f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ipmitool <https://gist.github.com/aee8998dfdda336c6f2129f5ac4185e7>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/system/ipmitool/default.nix:16:5:
```
   |
16 |     (fetchpatch {
   |     ^
```
