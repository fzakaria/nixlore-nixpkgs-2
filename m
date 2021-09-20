From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: 2.1.0 -> 2.1.1
Date: Mon, 20 Sep 2021 08:05:32 +0000
Message-ID: <138168.c922710282@nixpkgs.nixlore.dev>
In-Reply-To: <138168@nixpkgs.nixlore.dev>
References: <138168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138168#issuecomment-922710282
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zfsUnstable` bump can be backported. Unfortunately in 2.0.5 -> 2.1.0 ZFS changed some CLI semantics for `zpool` and `zfs`, so backporting `zfsStable` is maybe not a good idea.
