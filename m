From: "QJoly" <github@thoughtless.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Subtitlr: init at 0.1.0
Date: Tue, 30 May 2023 06:15:21 +0000
Message-ID: <234942.patch.dde339d4c94f@nixpkgs.nixlore.dev>
In-Reply-To: <234942@nixpkgs.nixlore.dev>
References: <234942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234942/commits/dde339d4c94f95851ef2342db822bef9964b2cd7
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

terraform-providers.infoblox: 2.3.0 -> 2.4.0

terraform-providers.pagerduty: 2.14.5 -> 2.14.6

terraform-providers.scaleway: 2.19.0 -> 2.20.0

build(deps): bump cachix/install-nix-action from 20 to 21

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 20 to 21.
- [Release notes](https://github.com/cachix/install-nix-action/releases)
- [Commits](https://github.com/cachix/install-nix-action/compare/v20...v21)

---
updated-dependencies:
- dependency-name: cachix/install-nix-action
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>

powershell: drop openssl_1_1

zinit: 3.7 -> 3.11.0

picard: Fix inputs

Add qt5.qtwayland - for the wrapper.
Put most qt5 inputs in `buildInputs` - not `nativeBuildInputs`.
Remove `fetchpatch` unused argument.

prom2json: 1.3.2 -> 1.3.3

httplib: 0.12.3 -> 0.12.4

credhub-cli: 2.9.15 -> 2.9.16

rust-analyzer-unwrapped: 2023-05-22 -> 2023-05-29

goflow2: 1.3.3 -> 1.3.4

webhook: 2.8.0 -> 2.8.1

vtm: 0.9.9k -> 0.9.9l

linux_xanmod: 6.1.29 -> 6.1.30

pdal: 2.4.3 -> 2.5.4

powershell: 7.3.2 -> 7.3.4

cloudflared: 2023.5.0 -> 2023.5.1

pqrs: 0.2.2 -> 0.3.1

signalbackup-tools: 20230523 -> 20230528-1

clickhouse-backup: 2.2.6 -> 2.2.7

amazon-ecr-credential-helper: 0.7.0 -> 0.7.1

flacon: 11.0.0 -> 11.1.0

plumed: 2.8.2 -> 2.9.0

limitcpu: 2.9 -> 3.0

frp: 0.48.0 -> 0.49.0

minio-client: 2023-05-18T16-59-00Z -> 2023-05-26T23-31-54Z

netbird-ui: 0.20.3 -> 0.20.5

dagger: 0.5.3 -> 0.6.0

re-flex: 3.3.2 -> 3.3.3

pacparser: 1.4.1 -> 1.4.2

clj-kondo: 2023.05.18 -> 2023.05.26

flrig: 1.4.8 -> 2.0.0

router: 1.18.1 -> 1.19.0

theforceengine: 1.09.100 -> 1.09.200

lhasa: 0.3.1 -> 0.4.0

guile-opengl: 0.1.0 -> 0.2.0

shotman: 0.4.1 -> 0.4.3

pleroma: 2.5.1 -> 2.5.2

Security update, fixes a critical bug in the media proxy.

The crypt dependency was removed, dropping the libxcrypt-legacy
workaround \0/.

Full changelog there:
https://git.pleroma.social/pleroma/pleroma/-/releases/v2.5.2

buildGoModule: format

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>

memcached: 1.6.19 -> 1.6.20

krill: 0.12.3 -> 0.13.0

calico-pod2daemon: 3.25.1 -> 3.26.0

python311Packages.django-rest-registration: 0.7.3 -> 0.8.2

buildkite-agent: 3.46.1 -> 3.47.0

invidious: unstable-2023-05-08 -> 2023-05-25

eksctl: 0.142.0 -> 0.143.0

python310Packages.azure-containerregistry: 1.0.0 -> 1.1.0

python310Packages.azure-containerregistry: update disabled

- add format
- add missing input

prometheus-node-exporter: 1.5.0 -> 1.6.0

prometheus-pushgateway: 1.5.1 -> 1.6.0

supabase-cli: 1.64.2 -> 1.64.8

gopsuinfo: 0.1.3 -> 0.1.4

clamav: 1.0.1 -> 1.1.0

keama: init at 4.4.3-P1

rathole: 0.4.7 -> 0.4.8

rl-2305: alpha version for 23.05

This is an alpha version worked out by the release managers.

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>

doc: clarify that meta.timeout is only for Hydra

I read this and expected it to be a timeout that was always applied
when building the derivation, but it's actually a Hydra-specific
thing.

python3.pkgs.glean-sdk: unvendor lmdb

asnmap: 1.0.3 -> 1.0.4

gpg-tui: 0.9.5 -> 0.9.6

catnip: init at 1.8.0

https://github.com/noriah/catnip

ddnet: 17.0 -> 17.0.1

https://ddnet.org/downloads/#17.0.1

ddnet: 17.0.1 -> 17.0.2

https://ddnet.org/downloads/#17.0.2

lightning-loop: 0.23.0-beta -> 0.24.1-beta

mongodb-compass: 1.36.4 -> 1.37.0

maddy: 0.6.3 -> 0.7.0

Diff: https://github.com/foxcpp/maddy/compare/v0.6.3...v0.7.0

nixos/maddy: change secrets option to accept a list of paths

flirc: lock readline to 6.x version as required

libreoffice-still: 7.4.6.2 -> 7.4.7.2

libreoffice-fresh: 7.5.2.2 -> 7.5.4.1

snagboot: init at 1.0

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>

nixos/vmalert: init

xfce.xfce4-session: 4.18.2 -> 4.18.3

https://gitlab.xfce.org/xfce/xfce4-session/-/compare/xfce4-session-4.18.2...xfce4-session-4.18.3

grype: 0.62.1 -> 0.62.2

Diff: https://github.com/anchore/grype/compare/refs/tags/v0.62.1...v0.62.2

Changelog: https://github.com/anchore/grype/releases/tag/v0.62.2

flyctl: 0.1.18 -> 0.1.20

python3Packages.langchain: 0.0.183 -> 0.0.184

Diff: https://github.com/hwchase17/langchain/compare/refs/tags/v0.0.183...v0.0.184

Changelog: https://github.com/hwchase17/langchain/releases/tag/v0.0.184

ockam: 0.87.0 -> 0.88.0

openssl_1_1: 1.1.1t -> 1.1.1u

https://github.com/openssl/openssl/blob/OpenSSL_1_1_1u/NEWS

Fixes: CVE-2023-2650, CVE-2023-0466, CVE-2023-0465, CVE-2023-0464

maintainers: add flemzord

moon: init at v1.5.1

oxidized: 0.26.3 -> 0.29.1 (#234001)

This commit updates oxidized, fixes the oxidized-script executable
and removes the non existing oxidized-web executable (oxidized-web is
just a library for oxidized and does not provide a executable).

python310Packages.pydyf: 0.5.0 -> 0.6.0

python310Packages.weasyprint: 58.1 -> 59.0

vencord: 1.1.6 -> 1.2.5

denaro: 2023.2.2 -> 2023.5.0; add updateScript

python311Packages.pyzipper: init at 0.3.6

python311Packages.xknxproject: init at 3.1.0

python311Packages.aioairzone-cloud: init at 0.1.6

bun: 0.6.3 -> 0.6.5

nixVersions.nix_2_15: 2.15.0 -> 2.15.1

hyprwm: update packages

hyprland: 0.25.0 -> 0.26.0
hyprpaper: 0.2.0 -> 0.4.0
hyprpicker: 0.1.0 -> 0.1.1
xdg-desktop-portal-hyprland: 0.3.1 -> 0.4.0

python311Packages.dvc-data: 0.52.0 -> 0.53.0

Diff: https://github.com/iterative/dvc-data/compare/refs/tags/0.52.0...0.53.0

Changelog: https://github.com/iterative/dvc-data/releases/tag/0.53.0

cameradar: Mark as broken

qmidiarp: 0.6.7 -> 0.7.0

erdtree: 3.0.0 -> 3.0.1

Diff: https://github.com/solidiquis/erdtree/compare/v3.0.0...v3.0.1

Changelog: https://github.com/solidiquis/erdtree/releases/tag/v3.0.1

haruna: 0.10.3 -> 0.11.0

python3Packages.mautrix: 0.19.14 -> 0.19.16

Diff: https://github.com/mautrix/python/compare/refs/tags/v0.19.14...v0.19.16

Changelog: https://github.com/mautrix/python/releases/tag/v0.19.16

mautrix-telegram: 0.13.0 -> 0.14.0

Diff: https://github.com/mautrix/telegram/compare/refs/tags/v0.13.0...v0.14.0

python311Packages.meshtastic: 2.1.6 -> 2.1.7

Diff: https://github.com/meshtastic/Meshtastic-python/compare/refs/tags/2.1.6...2.1.7

Changelog: https://github.com/meshtastic/python/releases/tag/2.1.7

python311Packages.aliyun-python-sdk-kms: 2.16.0 -> 2.16.1

Changelog: https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-kms/ChangeLog.txt

python311Packages.types-requests: 2.31.0.0 -> 2.31.0.1

chromiumBeta: 114.0.5735.35 -> 114.0.5735.45

chromiumDev: 115.0.5773.4 -> 115.0.5790.3

runme: 1.2.1 -> 1.2.2

Diff: https://github.com/stateful/runme/compare/v1.2.1...v1.2.2

Changelog: https://github.com/stateful/runme/releases/tag/vv1.2.2

linux: 4.14.315 -> 4.14.316

linux: 4.19.283 -> 4.19.284

linux: 5.10.180 -> 5.10.181

linux: 5.15.113 -> 5.15.114

linux: 5.4.243 -> 5.4.244

linux: 6.1.30 -> 6.1.31

linux: 6.3.4 -> 6.3.5

linux-rt_5_15: 5.15.111-rt63 -> 5.15.113-rt64

linux_latest-libre: 19299 -> 19308

linux/hardened/patches/4.14: 4.14.314-hardened1 -> 4.14.315-hardened1

linux/hardened/patches/4.19: 4.19.282-hardened1 -> 4.19.283-hardened1

linux/hardened/patches/5.10: 5.10.179-hardened1 -> 5.10.180-hardened1

linux/hardened/patches/5.15: 5.15.111-hardened1 -> 5.15.112-hardened1

linux/hardened/patches/5.4: 5.4.242-hardened1 -> 5.4.243-hardened1

linux/hardened/patches/6.1: 6.1.28-hardened1 -> 6.1.29-hardened1

rbdoom-3-bfg: 1.5.0 -> 1.5.1

python311Packages.tplink-omada-client: 1.2.5 -> 1.3.0

Changelog: https://github.com/MarkGodwin/tplink-omada-api/releases/tag/release%2Fv1.3.0

python310Packages.types-deprecated: init at 1.2.9.2

python311Packages.pyquil: 3.5.0 -> 3.5.2

Diff: https://github.com/rigetti/pyquil/compare/refs/tags/v3.5.0...v3.5.2

Changelog: https://github.com/rigetti/pyquil/blob/v3.5.2/CHANGELOG.md

python311Packages.intake-parquet: 0.2.3 -> 0.3.0

Diff: https://github.com/intake/intake-parquet/compare/0.2.3...0.3.0

python310Packages.intake: 0.6.8 -> 0.7.0

Diff: https://github.com/intake/intake/compare/refs/tags/0.6.8...0.7.0

Changelog: https://github.com/intake/intake/blob/0.7.0/docs/source/changelog.rst

python311Packages.peaqevcore: 15.3.1 -> 18.0.6

Changelog: https://github.com/elden1337/peaqev-core/releases/tag/18.0.6

bearer: fix version

bearer: add version test

httpdump: 20210126-d2e0dea -> unstable-2023-05-07

python311Packages.python-roborock: 0.18.6 -> 0.18.9

Diff: https://github.com/humbertogontijo/python-roborock/compare/refs/tags/v0.18.6...v0.18.9

Changelog: https://github.com/humbertogontijo/python-roborock/blob/v0.18.9/CHANGELOG.md

python311Packages.python-roborock: add input for darwin

python311Packages.zeroconf: 0.62.0 -> 0.63.0

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.62.0...0.63.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.63.0

python311Packages.sentry-sdk: 1.21.1 -> 1.24.0

Diff: https://github.com/getsentry/sentry-python/compare/refs/tags/1.21.1...1.24.0

Changelog: https://github.com/getsentry/sentry-python/blob/1.24.0/CHANGELOG.md

laminar: 1.2 → 1.3

gh: 2.29.0 -> 2.30.0

Diff: https://github.com/cli/cli/compare/v2.29.0...v2.30.0

Changelog: https://github.com/cli/cli/releases/tag/v2.30.0

chromiumBeta: Fix the build with LLVM 16 by reverting a commit

This reverts a small commit [0] that adds the flag
"-disable-auto-upgrade-debug-info" as it requires an unreleased LLVM
version or the build will fail with the following error message:
```
ld.lld: error: -mllvm: ld.lld: Unknown command line argument '-disable-auto-upgrade-debug-info'.  Try: '/nix/store/bx494s1r30zwa7zdsyg72sjryy0k0pyg-llvm-binutils-16.0.1/bin/ld.lld --help'
ld.lld: Did you mean '--disable-auto-paired-vec-st'?
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

See [1] for a full example output.

Thanks to Lorenz Brun for the analysis/help [2].

[0]: https://github.com/chromium/chromium/commit/54969766fd2029c506befc46e9ce14d67c7ed02a
[1]: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1542887001
[2]: https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1542927502

automatic-timezoned: 1.0.92 -> 1.0.93

python311Packages.aioesphomeapi: 13.7.5 -> 13.9.0

Diff: https://github.com/esphome/aioesphomeapi/compare/refs/tags/v13.7.5...v13.9.0

Changelog: https://github.com/esphome/aioesphomeapi/releases/tag/v13.9.0

checkov: 2.3.261 -> 2.3.264

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/2.3.261...2.3.264

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/2.3.264

jackett: 0.21.34 -> 0.21.88

helix: switch back to release tarball

erlang_odbc_javac: 25.3.2 -> 25.3.2.1

yuzu: mainline 1437 -> 1452, early access 3596 -> 3621

rustypaste: 0.9.1 -> 0.10.0

Diff: https://github.com/orhun/rustypaste/compare/v0.9.1...v0.10.0

Changelog: https://github.com/orhun/rustypaste/blob/v0.10.0/CHANGELOG.md

dontgo403: 0.9.1 -> 0.9.3

libcyaml: 1.4.0 -> 1.4.1

shell_gpt: 0.9.0 -> 0.9.1

ledger-live-desktop: 2.58.0->2.60.0

ledger-live-desktop: 2.58.0->2.60.0

ocamlPackages.ocplib-endian: fix for OCaml 5.0

ocamlPackages.lwt: fix for OCaml 5.0

ocamlPackages.iter: 1.6 → 1.7

alt-ergo: 2.4.2 → 2.4.3

terraform-providers.akamai: 3.6.0 -> 4.0.0

terraform-providers.cloudflare: 4.6.0 -> 4.7.0

terraform-providers.google: 4.66.0 -> 4.67.0

terraform-providers.google-beta: 4.66.0 -> 4.67.0

terraform-providers.newrelic: 3.23.0 -> 3.24.0

terraform-providers.pagerduty: 2.14.6 -> 2.15.0

terraform-providers.snowflake: 0.64.0 -> 0.65.0

ruby: fix typo

cocoapods: 1.12.0 -> 1.12.1

Updated using pkgs/development/tools/cocoapods/update

python310Packages.openstacksdk: 1.1.0 -> 1.2.0

python3Packages.edk2-pytool-library: 0.15.0 -> 0.15.1

Diff: https://github.com/tianocore/edk2-pytool-library/compare/v0.15.0...v0.15.1

Changelog: https://github.com/tianocore/edk2-pytool-library/releases/tag/v0.15.1

python310Packages.archinfo: 9.2.52 -> 9.2.53

python310Packages.ailment: 9.2.52 -> 9.2.53

python310Packages.pyvex: 9.2.52 -> 9.2.53

python310Packages.claripy: 9.2.52 -> 9.2.53

python310Packages.cle: 9.2.52 -> 9.2.53

python310Packages.angr: 9.2.52 -> 9.2.53

python311Packages.asysocks: 0.2.5 -> 0.2.7

Changelog: https://github.com/skelsec/asysocks/releases/tag/0.2.7

python311Packages.minikerberos: 0.4.0 -> 0.4.1

Changelog: https://github.com/skelsec/minikerberos/releases/tag/0.4.1

python311Packages.asyauth: 0.0.13 -> 0.0.14

Changelog: https://github.com/skelsec/asyauth/releases/tag/0.0.14

python311Packages.aiosmb: 0.4.4 -> 0.4.6

Changelog: https://github.com/skelsec/aiosmb/releases/tag/0.4.6

python311Packages.aiowinreg: 0.0.9 -> 0.0.10

Diff: https://github.com/skelsec/aiowinreg/compare/refs/tags/0.0.9...0.0.10

Changelog: https://github.com/skelsec/aiowinreg/releases/tag/0.0.10

python311Packages.msldap: 0.4.7 -> 0.5.5

Changelog: https://github.com/skelsec/msldap/releases/tag/0.5.5

python311Packages.aesedb: 0.1.3 -> 0.1.4

Diff: https://github.com/skelsec/aesedb/compare/refs/tags/0.1.3...0.1.4

Changelog: https://github.com/skelsec/aesedb/releases/tag/0.1.4

python311Packages.pypykatz: 0.6.6 -> 0.6.8

Changelog: https://github.com/skelsec/pypykatz/releases/tag/0.6.8

sleek: init at 0.3.0

blueberry: add missing libnotify

ref: https://github.com/NixOS/nixpkgs/issues/234833

postgresql11JitPackages.pgroonga: 3.0.1 -> 3.0.3

postgresqlPackages.pgroonga: 3.0.3 -> 3.0.5

https://github.com/pgroonga/pgroonga/releases/tag/3.0.5

postgresqlPackages.pgroonga: add changelog to meta

python310Packages.tubeup: 28.5.2023 -> 2023.5.29

Changelog: https://github.com/bibanon/tubeup/releases/tag/2023.5.29

python310Packages.ibm-cloud-sdk-core: 3.16.5 -> 3.16.6
---
 .../manual/release-notes/rl-2305.section.md   |  2 ++
 .../terraform-providers/providers.json        | 34 +++++++++----------
 pkgs/top-level/all-packages.nix               | 10 ++++++
 3 files changed, 29 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index c2a4b69b8625..46c2c4a77d52 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -97,6 +97,8 @@ In addition to numerous new and updated packages, this release has the following
 
 - [ivpn](https://www.ivpn.net/), a secure, private VPN with fast WireGuard connections. Available as [services.ivpn](#opt-services.ivpn.enable).
 
+- [vmalert](https://victoriametrics.com/), an alerting engine for VictoriaMetrics. Available as [services.vmalert](#opt-services.vmalert.enable).
+
 - [jellyseerr](https://github.com/Fallenbagel/jellyseerr), a web-based requests manager for Jellyfin, forked from Overseerr. Available as [services.jellyseerr](#opt-services.jellyseerr.enable).
 
 - [kavita](https://kavitareader.com), a self-hosted digital library. Available as [services.kavita](options.html#opt-services.kavita.enable).
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index a54ac99b362b..6a1fc89a1811 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -37,13 +37,13 @@
     "vendorHash": "sha256-5m2ZZ/tuLz8zTt8B1TiokDZeQ9qJYeaVEhqMU04zV2s="
   },
   "akamai": {
-    "hash": "sha256-P/5tLtcPqhf48DqqMKKNCOrvT+I60N9rC1W/4RdFXqY=",
+    "hash": "sha256-IbftoN1fnnl6Z4SkW2DsPvlaNTSLc+oskJBnAM2afpg=",
     "homepage": "https://registry.terraform.io/providers/akamai/akamai",
     "owner": "akamai",
     "repo": "terraform-provider-akamai",
-    "rev": "v3.6.0",
+    "rev": "v4.0.0",
     "spdx": "MPL-2.0",
-    "vendorHash": "sha256-nwl8GvS/hc07xSzM+wEwOAkT9oQcAuguHaEcM1nWjwg="
+    "vendorHash": "sha256-Z7HlUJ5VuQ7rBhoprmvS6HwNZ53iUoBnfXzKTV43bzE="
   },
   "alicloud": {
     "hash": "sha256-mwYwZObU2WadA1X3EiCVh5T1iHYfPzluEHSUZtrMz98=",
@@ -218,13 +218,13 @@
     "vendorHash": "sha256-qIgr+ynaNSfNx1iW5RJrNHvEnlr46dBzIi+5IXYn+3Q="
   },
   "cloudflare": {
-    "hash": "sha256-vVVwWZAkTzEQ+toZOblEoq1Xg4zC4zZD4Eoi1ocU6Rc=",
+    "hash": "sha256-IzxNaYobiQcvXFW+Gd7XQUoo3uI4KI2jdfd9JAMw5Cw=",
     "homepage": "https://registry.terraform.io/providers/cloudflare/cloudflare",
     "owner": "cloudflare",
     "repo": "terraform-provider-cloudflare",
-    "rev": "v4.6.0",
+    "rev": "v4.7.0",
     "spdx": "MPL-2.0",
-    "vendorHash": "sha256-NuvPhARQucbVEmO6iLWPZDe9VF/xROCbmC7jM7srUmE="
+    "vendorHash": "sha256-jAdeCVr1hWVPwWFbxiaVP1aF8LeJFi2ua2vM9r65mKI="
   },
   "cloudfoundry": {
     "hash": "sha256-SFA0rG80BWaJHwvAWEugdVd3nR+YGflyYONOuoS++P8=",
@@ -437,22 +437,22 @@
     "vendorHash": "sha256-KD9X7EOH1btgLtssuz1FFOGtmfNao8HBcKJDty1wtpY="
   },
   "google": {
-    "hash": "sha256-lsI1hR9bhzFuepDDNKV761DXbdPJHOvm4OeHg4eVlgU=",
+    "hash": "sha256-fOgHJ7fTuMYTEO0GfYkuNRumA++geAx4UiVFMjVq3c8=",
     "homepage": "https://registry.terraform.io/providers/hashicorp/google",
     "owner": "hashicorp",
     "proxyVendor": true,
     "repo": "terraform-provider-google",
-    "rev": "v4.66.0",
+    "rev": "v4.67.0",
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-O7lg3O54PedUEwWL34H49SvSBXuGH1l5joqEXgkew5Q="
   },
   "google-beta": {
-    "hash": "sha256-iSHTFT+AbTOn+DoaMnkw3oiU4IDMEZOsj0S5TPX8800=",
+    "hash": "sha256-keX6FMqAaWJS8qZ1TjHye94hJ532voVp6atwDuy3u5g=",
     "homepage": "https://registry.terraform.io/providers/hashicorp/google-beta",
     "owner": "hashicorp",
     "proxyVendor": true,
     "repo": "terraform-provider-google-beta",
-    "rev": "v4.66.0",
+    "rev": "v4.67.0",
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-O7lg3O54PedUEwWL34H49SvSBXuGH1l5joqEXgkew5Q="
   },
@@ -764,11 +764,11 @@
     "vendorHash": null
   },
   "newrelic": {
-    "hash": "sha256-GTjrbA1IX2OxHDdxyTprWH/ctvjlXJUvqdxqcvDA1ug=",
+    "hash": "sha256-Dz+aVO6RpGcgo9LCPHFdYCiJ3ja+ftJFii5wWQm0/jc=",
     "homepage": "https://registry.terraform.io/providers/newrelic/newrelic",
     "owner": "newrelic",
     "repo": "terraform-provider-newrelic",
-    "rev": "v3.23.0",
+    "rev": "v3.24.0",
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-WjiTfHs+MEc06aNstblGKvd3cTj49JF1fvm+tuR2WH8="
   },
@@ -882,11 +882,11 @@
     "vendorHash": null
   },
   "pagerduty": {
-    "hash": "sha256-78DCzzGya9BKzzY4DXG/H+JidqPHObKmxlDCgG08cb8=",
+    "hash": "sha256-nQy0LYiYoj+d8LaCRJflMwBA9obBD4XUG0oP/9nq/jY=",
     "homepage": "https://registry.terraform.io/providers/PagerDuty/pagerduty",
     "owner": "PagerDuty",
     "repo": "terraform-provider-pagerduty",
-    "rev": "v2.14.6",
+    "rev": "v2.15.0",
     "spdx": "MPL-2.0",
     "vendorHash": null
   },
@@ -1026,13 +1026,13 @@
     "vendorHash": null
   },
   "snowflake": {
-    "hash": "sha256-2eS56WAEVz1nYiYmfthharyX9giEQ/8kufAwyHCG6PM=",
+    "hash": "sha256-uHcmAcH2LSypfUFPhB6WmDJL00Oq6andSYSI37s/gJM=",
     "homepage": "https://registry.terraform.io/providers/Snowflake-Labs/snowflake",
     "owner": "Snowflake-Labs",
     "repo": "terraform-provider-snowflake",
-    "rev": "v0.64.0",
+    "rev": "v0.65.0",
     "spdx": "MIT",
-    "vendorHash": "sha256-lJUkSd3v8VVoOI9ywiUh7wEPyvhF9Ip2v9kJ43hCwsI="
+    "vendorHash": "sha256-ZNkZ2GMSBZHz+L626VqT7pTeb8fSYkaCi84O5ggd1FM="
   },
   "sops": {
     "hash": "sha256-D1Yzs8hDimMP9y8ZRbizEhic3vGtLcZjOVSuSMUAqPk=",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 414489745c03..0eb7e15271fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1705,8 +1705,14 @@ with pkgs;
 
   shell-genie = callPackage  ../applications/misc/shell-genie { };
 
+<<<<<<< HEAD
   subtitlr = callPackage  ../applications/audio/subtitlr { };
 
+||||||| parent of 4c1fb21f84a (snagboot: init at 1.0)
+=======
+  snagboot = python3.pkgs.callPackage  ../applications/misc/snagboot { };
+
+>>>>>>> 4c1fb21f84a (snagboot: init at 1.0)
   simple-dlna-browser = callPackage ../tools/networking/simple-dlna-browser { };
 
   sorted-grep = callPackage ../tools/text/sorted-grep { };
@@ -16631,6 +16637,8 @@ with pkgs;
 
   shmig = callPackage ../development/tools/database/shmig { };
 
+  sleek = callPackage ../development/tools/database/sleek { };
+
   smlfmt = callPackage ../development/tools/smlfmt { };
 
   # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
@@ -18878,6 +18886,8 @@ with pkgs;
       else llvmPackages.stdenv;
   };
 
+  moon = callPackage ../development/tools/build-managers/moon/default.nix { };
+
   msgpack-tools = callPackage ../development/tools/msgpack-tools { };
 
   msgpuck = callPackage ../development/libraries/msgpuck { };
