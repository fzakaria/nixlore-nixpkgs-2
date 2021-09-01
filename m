From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 01 Sep 2021 03:34:15 +0000
Message-ID: <136340.c909846836@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-909846836
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The current state of the channel is one where zfs is broken with linuxPackages_latest.

`boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` is supposed to be set for ZFS not `linuxPackages_latest`. (This needs documentation.)
