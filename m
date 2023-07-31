From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Mon, 31 Jul 2023 11:54:39 +0000
Message-ID: <245561.c1658222617@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1658222617
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I understand this sentiment completely. My personal opinion would be to leave the EOL kernel in tree, but mark it as insecure. I don't maintain the kernel package though and I know that suggestion is not favored by many people.

fwiw https://nixos.org/manual/nixos/stable/index.html#sec-linux-zfs
In other words, downgrading the minimum compatible zfs version was the policy the kernel package maintainers (including me) followed in the past already.

I know that this is a debate we had in the past already (see also https://discourse.nixos.org/t/aggressive-kernel-removal-on-eol-in-nixos/23097 for more context) and I can understand the pain considering that I'm also using ZFS pretty heavily, but as a package maintainer of the linux kernels I'm pretty strictly against keeping EOLed kernels in here.
