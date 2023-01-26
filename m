From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Thu, 26 Jan 2023 13:51:47 +0000
Message-ID: <212762.c1405034900@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1405034900
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I would try removing all the `zfsutil` mount options. From the description, it doesn't sound like this should be set by users (e.g. when mounting ZFS filesystems via mount or via systemd).

It sounds like `zfsutil` is an internal ZFS option, set by the `zfs` command automatically when ZFS mounts a filesystem.
