From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.shell: uses default model
Date: Sun, 07 Feb 2021 11:04:10 +0000
Message-ID: <112284.c774654766@nixpkgs.nixlore.dev>
In-Reply-To: <112284@nixpkgs.nixlore.dev>
References: <112284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112284#issuecomment-774654766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112284` at a9e03c40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- terraform-full
- terraform-providers.shell <https://gist.github.com/c9e7d2201f4a5dd23184e43783d186e3>

  4 warnings produced:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:143:9:
```
    |
143 |         ./provider-path.patch
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:144:9:
```
    |
144 |         (fetchpatch {
    |         ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:155:17:
```
    |
155 |     patches = [ ./provider-path.patch ];
    |                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/cluster/terraform/default.nix:163:17:
```
    |
163 |     patches = [ ./provider-path.patch ];
    |                 ^
```
