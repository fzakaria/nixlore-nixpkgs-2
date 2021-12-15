From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 08:38:57 +0000
Message-ID: <150580.c994497057@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-994497057
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rien If you enable this option it will print in bold red
```
trace: You have disabled the ZFS kernel module version check. This can lead to pool corruption or data loss.
```
plus there is another warning in the option description. I would rather want to avoid shoving yet more complexity into the ZFS configuration, especially because probably next week someone will come out and complain that there is no way to disable the check for all kernel versions.
