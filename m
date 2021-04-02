From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: update to 1.20.0, replace zlib to zlib-ng
Date: Fri, 02 Apr 2021 17:56:04 +0000
Message-ID: <118338.c812641027@nixpkgs.nixlore.dev>
In-Reply-To: <118338@nixpkgs.nixlore.dev>
References: <118338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118338#issuecomment-812641027
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118338` at a03ca279 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- devpi-client
- devpi-server
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- openresty

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/http/nginx/generic.nix:119:5:
```
    |
119 |     ./nix-skip-check-logs-path.patch
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/http/nginx/generic.nix:131:5:
```
    |
131 |     (fetchpatch {
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/http/nginx/generic.nix:113:5:
```
    |
113 |     (substituteAll {
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/http/nginx/generic.nix:127:5:
```
    |
127 |     (fetchpatch {
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/http/nginx/generic.nix:123:5:
```
    |
123 |     (fetchpatch {
    |     ^
```
--------

Result of `nixpkgs-review pr 118338` at a03ca279 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- devpi-client
- devpi-server
- nginx (nginxStable)
- nginxMainline
- nginxShibboleth
- openresty
