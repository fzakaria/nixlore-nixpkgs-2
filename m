From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 12:47:12 +0000
Message-ID: <119100.c817302393@nixpkgs.nixlore.dev>
In-Reply-To: <119100@nixpkgs.nixlore.dev>
References: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100#issuecomment-817302393
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was referring to sqlite databases in general. But more broadly, I defrag files I know get fragmented due to many random writes.

In some cases that's not enough. For example, for VMs I have a dedicated LVM volume group. For my bitcoin lightning node (clightning), it put its data files on ext4.
