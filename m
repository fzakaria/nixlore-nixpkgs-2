From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Mon, 17 Aug 2020 05:51:17 +0000
Message-ID: <91509.c674671094@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-674671094
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this really fix the issue? In the [release notes of zfs-0.8.4](https://github.com/openzfs/zfs/releases/tag/zfs-0.8.4) it says that kernel versions up to 5.6 are supported, but `linuxPackages_latest` is version 5.7.
