From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm-agent: 2.3.1319.0 -> 3.0.755.0
Date: Tue, 02 Mar 2021 18:49:57 +0000
Message-ID: <114874.c789131611@nixpkgs.nixlore.dev>
In-Reply-To: <114874@nixpkgs.nixlore.dev>
References: <114874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114874#issuecomment-789131611
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114874` at 77879e39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ssm-agent <https://gist.github.com/912e287dd3bb85812bf3ae03923d73bd>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:42:5:
```
   |
42 |     ./0001-Disable-NIC-tests-that-fail-in-the-Nix-sandbox.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:43:5:
```
   |
43 |     ./0002-version-gen-don-t-use-unnecessary-constants.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 114874` at 77879e39 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ssm-agent <https://gist.github.com/dc8ca7406edc7382f90891084d75e876>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:42:5:
```
   |
42 |     ./0001-Disable-NIC-tests-that-fail-in-the-Nix-sandbox.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:43:5:
```
   |
43 |     ./0002-version-gen-don-t-use-unnecessary-constants.patch
   |     ^
```
