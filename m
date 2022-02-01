From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.4.3 -> 12.4.4
Date: Tue, 01 Feb 2022 17:25:44 +0000
Message-ID: <150434.r869513546@nixpkgs.nixlore.dev>
In-Reply-To: <150434@nixpkgs.nixlore.dev>
References: <150434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150434#pullrequestreview-869513546
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran a rebuild of direct reverse-deps:

Result of `nixpkgs-review pr 150434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- i3blocks-gaps
- linuxKernel.packages.linux_5_10.zfsStable
- linuxKernel.packages.linux_5_10_hardened.zfsStable
- sysstat
- zfs

Changelog seems harmless (small fixes):
http://sebastien.godard.pagesperso-orange.fr/changelog.html

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
