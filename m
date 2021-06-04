From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urllib3: 1.26.4 -> 1.26.5
Date: Fri, 04 Jun 2021 12:18:21 +0000
Message-ID: <125640.c854661519@nixpkgs.nixlore.dev>
In-Reply-To: <125640@nixpkgs.nixlore.dev>
References: <125640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125640#issuecomment-854661519
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125640` at 6e7e1ea4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- opentsdb
- pig
- spark

  10033 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- acd-cli
- acousticbrainz-client
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- ...

  6 packages built successfully:

- python38Packages.betamax
- python38Packages.flask
- python38Packages.requests
- sphinx (python38Packages.sphinx)
- python38Packages.urllib3
- python38Packages.werkzeug

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/urllib3/default.nix:15:3:
```
   |
15 | , pythonOlder
   |   ^
```
