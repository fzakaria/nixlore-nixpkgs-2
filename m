From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.requests: 2.25.1 -> 2.26.0
Date: Thu, 15 Jul 2021 04:20:52 +0000
Message-ID: <130224.c880379731@nixpkgs.nixlore.dev>
In-Reply-To: <130224@nixpkgs.nixlore.dev>
References: <130224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130224#issuecomment-880379731
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130224` at e3fb183c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  27 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- ocropus
- odpdown
- opentsdb
- pig
- rainbowstream
- spark
- unifi-video

  10177 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- _389-ds-base
- abcl
- acd-cli
- acousticbrainz-client
- adafruit-ampy
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ...

  3 packages built successfully:

- python39Packages.charset-normalizer
- python39Packages.requests
- sphinx (python39Packages.sphinx)

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/requests/default.nix:25:15:
```
   |
25 |   patches = [ ./0001-Prefer-NixOS-Nix-default-CA-bundles-over-certifi.patch ];
   |               ^
```
