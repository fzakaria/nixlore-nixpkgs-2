From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: init at 5.12.2
Date: Tue, 11 May 2021 14:10:03 +0000
Message-ID: <122438.c838542712@nixpkgs.nixlore.dev>
In-Reply-To: <122438@nixpkgs.nixlore.dev>
References: <122438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122438#issuecomment-838542712
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I think not all kernel modules are equal in that `zfs` is important to many. But in the long term we might want to think this through a bit. Perhaps we can come up with some kind of `kernelWithModules [...]` infrastructure, which points to the latest kernel that supports all desired features or something like that.
