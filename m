From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spike: fix build and tests.
Date: Fri, 12 Mar 2021 00:32:11 +0000
Message-ID: <116010.c797149055@nixpkgs.nixlore.dev>
In-Reply-To: <116010@nixpkgs.nixlore.dev>
References: <116010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116010#issuecomment-797149055
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116010` at a55a097b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- spike <https://gist.github.com/13b62aef01dd3cdf2782866d5c151df2>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/spike/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 116010` at a55a097b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- spike <https://gist.github.com/6fb9b9748589dee77d20d6fccb55acc3>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/virtualization/spike/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
