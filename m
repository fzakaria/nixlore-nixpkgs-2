From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.fonttools:_4.14.0_=E2=86=92_4.18?= =?utf-8?q?.2?=
Date: Thu, 24 Dec 2020 14:08:13 +0000
Message-ID: <103818.c750892963@nixpkgs.nixlore.dev>
In-Reply-To: <103818@nixpkgs.nixlore.dev>
References: <103818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103818#issuecomment-750892963
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce all build failures on master as well, seem unrelated.

Tested
* apktools
* patroni (#107425)
* avian
* axoloti
* foundationdb60
* hadoop_3_0, hadoop_3_1
* hdf_java
* hdfview
* python38Packages.foundationdb60
* python37Packages.foundationdb60
* processing fails because jdk won't build without the src in /nix/store
* python37Packages.slither-analyzer
* python38Packages.slither-analyzer
* python39Packages.foundationdb60
* python39Packages.slither-analyzer
* sourcetrail (#107533)
* tsm-client-withGui
* linuxPackages_5_10.virtualbox
* linuxPackages_latest-libre.virtualbox
* linuxPackages_latest_xen_dom0.virtualbox
* linuxPackages_zen.virtualbox
