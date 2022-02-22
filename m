From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Tue, 22 Feb 2022 18:41:19 +0000
Message-ID: <107688.c1048100274@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-1048100274
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose to help out btrfs and zfs the reserved space should be bigger. Maybe 64MB? And if the FS is smaller than 2GB, nothing?
