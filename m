From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpio: pull upstream fix for -fno-common compiler
Date: Mon, 13 Sep 2021 18:29:35 +0000
Message-ID: <137491.c918464784@nixpkgs.nixlore.dev>
In-Reply-To: <137491@nixpkgs.nixlore.dev>
References: <137491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137491#issuecomment-918464784
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137491` at f55fb213 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  39 packages marked as broken and skipped:

- airtame
- autotrace
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- dvd-slideshow
- electron_3
- electron_4
- electron_5
- epsxe
- git-dit
- globalplatform
- gnash
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- intecture-cli
- invoice2data
- jboss
- k2pdfopt
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- obinskit
- odpdown
- opentsdb
- pcsxr
- pig
- scribus
- spark
- termplay
- unifi-video
- vdrPlugins.xineliboutput
- xorg.libAppleWM

  16144 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- Fabric (python39Packages.Fabric)
- MIDIVisualizer
- R
- Sylk
- _389-ds-base
- abcl
- abiword
- ...

  27 packages built successfully:

- bacon
- bunyan-rs
- cargo
- cocom
- cpio
- csview
- fclones
- genact
- gitMinimal
- helix
- inferno
- joshuto
- menyoki
- ouch
- python39Packages.cryptography
- python39Packages.pyopenssl
- python39Packages.pyroma
- python39Packages.requests
- python39Packages.service-identity
- sphinx (python39Packages.sphinx)
- python39Packages.trustme
- quill
- rpg-cli
- s3rs
- taplo-cli
- texture-synthesis
- vaultwarden-postgresql

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/archivers/cpio/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/archivers/cpio/default.nix:34:3:
```
   |
34 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/cpio/default.nix:37:5:
```
   |
37 |     license = licenses.gpl3;
   |     ^
```
