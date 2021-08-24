From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpio: add patch for CVE-2021-38185
Date: Tue, 24 Aug 2021 05:56:31 +0000
Message-ID: <135316.c904344972@nixpkgs.nixlore.dev>
In-Reply-To: <135316@nixpkgs.nixlore.dev>
References: <135316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135316#issuecomment-904344972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135316` at b2c07a1a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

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
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- haskell.compiler.ghc8104
- haskell.compiler.integer-simple.ghc8104
- impressive
- intecture-cli
- invoice2data
- jboss
- k2pdfopt
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- obinskit
- odpdown
- opentsdb
- pcsxr
- pig
- scribus
- spark
- staruml
- terminus
- termplay
- tvheadend
- unifi-video
- vdrPlugins.xineliboutput
- xorg.libAppleWM

  15008 packages skipped due to time constraints:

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

  1 package built successfully:

- cpio

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/archivers/cpio/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/cpio/default.nix:31:5:
```
   |
31 |     license = licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/archivers/cpio/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
