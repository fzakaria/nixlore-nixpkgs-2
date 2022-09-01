From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS enabled in nixos/modules/profiles/base.nix breaks linuxPackages_latest
Date: Thu, 01 Sep 2022 21:22:55 +0000
Message-ID: <189184.c1234797832@nixpkgs.nixlore.dev>
In-Reply-To: <189184@nixpkgs.nixlore.dev>
References: <189184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189184#issuecomment-1234797832
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think this solution proposed in the comments of the previously linked issue is the best:

 - https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-932789533

We can have our cake and eat it too. Build `new_kernel_without_zfs` and `latest_kernel_with_zfs_support`. All the time.
