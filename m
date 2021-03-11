From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide (darwin): fix or enable darwin build for many packages (5)
Date: Thu, 11 Mar 2021 20:09:24 +0000
Message-ID: <115974.c797015902@nixpkgs.nixlore.dev>
In-Reply-To: <115974@nixpkgs.nixlore.dev>
References: <115974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115974#issuecomment-797015902
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115974` at bfa48bf3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- swift-im

  12 packages built successfully:

- ardour_5 <https://gist.github.com/b601410f29f5d10cb6649f56e0f3eb45>
- htmlcxx <https://gist.github.com/32ceaa631eb418eeaf30340b16bd6bc8>
- kissfft <https://gist.github.com/72ad606c3f98b887d0a7dae8a70149d1>
- levmar <https://gist.github.com/b91b54400350cd740267b1f335771a8b>
- lgogdownloader <https://gist.github.com/bfa6842abcc6b79dd2a0c16330d47681>
- libcli <https://gist.github.com/2479f696e3ecf8c9bc6004c4c2012fed>
- libcsptr <https://gist.github.com/057977c82669bf89764b0c850f7457fe>
- libnatpmp <https://gist.github.com/81484262196e55aa6d32ce061421fdfd>
- meshlab <https://gist.github.com/8118e071addd20eefe7f4de0f080818d>
- netsniff-ng <https://gist.github.com/bec9247179e3ddf4c4df92ba6d7566d2>
- qm-dsp <https://gist.github.com/bffb3aa1542cc7bb992c09dbae81d6d5>
- torrential <https://gist.github.com/76ef695ee8097e7bae5a9896026c9c7e>

  8 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/htmlcxx/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/levmar/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcli/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/htmlcxx/default.nix:13:15:
```
   |
13 |   patches = [ ./ptrdiff.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libcli/default.nix:15:7:
```
   |
15 |     [ (fetchurl {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/levmar/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/levmar/default.nix:11:3:
```
   |
11 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/htmlcxx/default.nix:18:5:
```
   |
18 |     license = licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 115974` at bfa48bf3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- swift-im

  11 packages built successfully:

- ardour_5 <https://gist.github.com/56cb1bdf974d0d9692de83d46199853c>
- htmlcxx <https://gist.github.com/807828c3ae7a190efe73efe13593e803>
- kissfft <https://gist.github.com/b1f94cdb0bc8f2d7f38f4f4f4a71646f>
- levmar <https://gist.github.com/144f4f40b291bb2be0a10c7f3478c7c1>
- lgogdownloader <https://gist.github.com/f2a7fae961da033a244b417226b83225>
- libcli <https://gist.github.com/3573065371d26297dd010bf706d6b45e>
- libnatpmp <https://gist.github.com/ae849b1052f74ffd12cf182ac34d79e7>
- meshlab <https://gist.github.com/2269a61175d281dd38068b45755182db>
- netsniff-ng <https://gist.github.com/55e55ed3e2b77a6416d1f5535b4c55f8>
- qm-dsp <https://gist.github.com/3821fcde45af162dccc48ed67d9ca491>
- torrential <https://gist.github.com/6373651bc6ca2e68218ba6836b10a598>

  8 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/htmlcxx/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/levmar/default.nix:23:3:
```
   |
23 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcli/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/htmlcxx/default.nix:13:15:
```
   |
13 |   patches = [ ./ptrdiff.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libcli/default.nix:15:7:
```
   |
15 |     [ (fetchurl {
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/levmar/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/levmar/default.nix:11:3:
```
   |
11 |   patchPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/htmlcxx/default.nix:18:5:
```
   |
18 |     license = licenses.lgpl2;
   |     ^
```
