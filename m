From: "BK1603" <BK1603@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Mon, 05 Oct 2020 12:36:52 +0000
Message-ID: <91986.c703603367@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-703603367
X-GitHub-Login: BK1603
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a good first bug, I'd like to help with this. I'm a bit confused with the approach to this though. [This](https://lkml.org/lkml/2020/9/24/810) says that a patch was applied for the problem, but I don't see it in the [linux kernel source tree](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/log/).

Can we use an overlay to add the patch to the `linux-5.7` package?
