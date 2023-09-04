From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: enum type for supportedFilesystems
Date: Mon, 04 Sep 2023 16:43:05 +0000
Message-ID: <253003.c1705527762@nixpkgs.nixlore.dev>
In-Reply-To: <253003@nixpkgs.nixlore.dev>
References: <253003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253003#issuecomment-1705527762
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More generally, how can we be sure that this in an exhaustive list of filesystems?

@999eagle good question. Looking at /proc/filesystems, there's a lot more filesystems that are not in this PR, but I'm not sure if we need them.
My /proc/filesystems is pretty small compared to [someone else's](https://www.cyberciti.biz/tips/tell-what-filesystems-linux-kernel-can-handle.html) I found online:
cat /proc/filesystems
<pre>nodev	sysfs
nodev	tmpfs
nodev	bdev
nodev	proc
nodev	cgroup
nodev	cgroup2
nodev	cpuset
nodev	devtmpfs
nodev	configfs
nodev	debugfs
nodev	tracefs
nodev	securityfs
nodev	sockfs
nodev	bpf
nodev	pipefs
nodev	ramfs
nodev	hugetlbfs
nodev	devpts
	ext3
	ext2
	ext4
	squashfs
	vfat
nodev	ecryptfs
	fuseblk
nodev	fuse
nodev	fusectl
nodev	efivarfs
nodev	mqueue
nodev	pstore
	btrfs
nodev	autofs
	xfs
	jfs
	msdos
	ntfs
	minix
	hfs
	hfsplus
	qnx4
	ufs
nodev	zfs
nodev	binfmt_misc
</pre></details
