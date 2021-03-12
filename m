From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Fri, 12 Mar 2021 15:56:09 +0000
Message-ID: <116067.c797580559@nixpkgs.nixlore.dev>
In-Reply-To: <116067@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#issuecomment-797580559
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116067` at 6ea7f7c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- empty <https://gist.github.com/b67681e29e204a3f4877b2ec970d12fa>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/empty/default.nix:18:3:
```
   |
18 |   buildInputs = [ which ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/empty/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/empty/default.nix:22:15:
```
   |
22 |   patches = [ ./allow-prefix-override.patch ./fix-cc-parameter-order.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/empty/default.nix:22:45:
```
   |
22 |   patches = [ ./allow-prefix-override.patch ./fix-cc-parameter-order.patch ];
   |                                             ^
```
--------

Result of `nixpkgs-review pr 116067` at 6ea7f7c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- empty <https://gist.github.com/080e05f62a36356644bf2153b03556d0>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/empty/default.nix:18:3:
```
   |
18 |   buildInputs = [ which ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/empty/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/empty/default.nix:22:15:
```
   |
22 |   patches = [ ./allow-prefix-override.patch ./fix-cc-parameter-order.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/empty/default.nix:22:45:
```
   |
22 |   patches = [ ./allow-prefix-override.patch ./fix-cc-parameter-order.patch ];
   |                                             ^
```
