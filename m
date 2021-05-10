From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux 5.4.114 breaks HDMI output on Raspberry Pi 3
Date: Mon, 10 May 2021 21:03:48 +0000
Message-ID: <121612.c837339007@nixpkgs.nixlore.dev>
In-Reply-To: <121612@nixpkgs.nixlore.dev>
References: <121612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121612#issuecomment-837339007
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I noticed that it is in general really unstable, and only noticed that it got worse with the update... I pinned it to the old version, and increased the `cma` value given on the kernel cmdline, which makes it more stable. I'll try the new kernel after it gets merged into nixos-unstable.
