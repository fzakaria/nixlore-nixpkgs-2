From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 3.1.0 -> 3.1.1
Date: Wed, 09 Jun 2021 13:27:10 +0000
Message-ID: <126345.c857693517@nixpkgs.nixlore.dev>
In-Reply-To: <126345@nixpkgs.nixlore.dev>
References: <126345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126345#issuecomment-857693517
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126345` at 41335cf5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- autotrace
- cassandra_2_1
- cassandra_2_2
- dvd-slideshow
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- invoice2data
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- opentsdb
- pig
- scribus
- spark
- termplay
- yaxg

  8900 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- MIDIVisualizer
- R
- abcl
- abiword
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- ...

  1 package built successfully:

- libaom

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libaom/default.nix:13:15:
```
   |
13 |   patches = [ ./outputs.patch ];
   |               ^
```
