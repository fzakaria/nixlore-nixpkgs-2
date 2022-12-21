From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Wed, 21 Dec 2022 10:20:48 +0000
Message-ID: <130125.c1361126297@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1361126297
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, It's not happening anymore.
I'm installing NixOS from Debian recovery OS provided by my VPS provider.
So It's bit wonky anyway.

All `nixos-install` invocations have thrown that error but after rebooting the recovery it was working again. I might have mounted the partitions incorrectly <picture data-single-emoji=":wizard-shrug:" title=":wizard-shrug:">https://single-emoji.vercel.app/api/emoji/eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..n8KXmQ8fMERsnW7Z.LMIRZLhyfOpe-YmJYhXBhqh1o3GlBpuyYd27q_2XVqsNwhtLYHQsPZZIOT7uMFgnmEz0T_0J0fmW9BiiuP3GgETxOge_QZCrBpIppPmLbEGZJXDNJw74T9itq1hbhQ.sTaCol5_YxUIZNLE4c7vHg</picture> .
