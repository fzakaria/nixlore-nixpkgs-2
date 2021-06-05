From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20210216-3.1 -> 20210522-3.1
Date: Sat, 05 Jun 2021 16:35:16 +0000
Message-ID: <125813.c855263935@nixpkgs.nixlore.dev>
In-Reply-To: <125813@nixpkgs.nixlore.dev>
References: <125813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125813#issuecomment-855263935
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125813` at 9632832e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  51 packages marked as broken and skipped:

- airtame
- autotrace
- cassandra_2_1
- cassandra_2_2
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
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- intecture-cli
- invoice2data
- jboss
- k2pdfopt
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- natron
- obinskit
- odpdown
- openssh_gssapi
- openssh_hpn
- opentsdb
- pcsxr
- pdfread
- pig
- scribus
- shellinabox
- spark
- staruml
- swift
- termplay
- tvheadend
- yaxg

  13202 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- EBTKS
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- Sylk
- abcl
- abiword
- accountsservice
- ...

  2 packages built successfully:

- libedit
- openssh

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libedit/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
