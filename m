From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migrate existing usages of fixup_yarn_lock with fixup-yarn-lock from prefetch-yarn-deps
Date: Tue, 27 Jun 2023 18:41:50 +0000
Message-ID: <240174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240174
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a follow-up to #214062 to migrate existing packages which use `fixup_yarn_lock` (from yarn2nix) to `fixup-yarn-lock` (from `prefetch-yarn-deps`)

It should be a drop-in replacement, just by adding `prefetch-yarn-deps` to `nativeBuildInputs` and changing the `fixup_yarn_lock` invocation to `fixup-yarn-lock`

cc @NixOS/node

### Packages to update

* [x] `muzika` #269323
* [x] `oni2` #269322
* [x] `drawio` #269321
* [x] `tandoor-recipes` #269319
* [x] `element-desktop` (and `element-desktop.seshat`) #269318
* [x] `element-web` #269317
* [x] `schildichat-desktop` #269315
* [x] `schildichat-web` #269314
* [x] `teams-for-linux` #269312
* [x] `thelounge` #269310
* [x] `gitlab` #269307
* [x] `sapling` #269305
* [x] `podman-desktop` #269304
* [x] `coder` #269303/#301512
* [x] `electron-fiddle` #269302
* [x] `anki` #269301
* [x] `heroic` #269300
* [x] `r2modman` #269299
* [x] `akkoma-frontends.admin-fe` #249954
* [x] `akkoma-frontends.akkoma-fe` #249954
* [x] `alice-lg` #269298
* [x] `mastodon` #269295
* [x] `peertube` #269294
* [x] `rmfakecloud.ui` #269293
* [x] `teleport` #269286
* [x] `discourse` #269287
* [x] `outline` #269999
* [x] `pgadmin` #269276
* [x] `ratman` #269285
* [x] `tilt` #269885
* [x] `hydrogen-web` #269903
* [x] `python311Packages.dash` #269907
* [x] `electron` #269933
* [x] `redisinsight-electron` #307467
* [x] `gotify-server` #269873
* [x] `grafana-agent` #269865
* [x] `insulator2` #323882 
* [x] `crabfit-frontend` #323883
* [x] `tetrio-desktop`(specifically the `tetrio-plus.nix` file, as the package itself doesn't use it) #323884

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240174
