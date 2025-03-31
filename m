From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Mon, 31 Mar 2025 14:35:03 +0000
Message-ID: <191620.c2766441924@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2766441924
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any filesystems mounted via eg luks that nixos isn't aware off and that isn't in the fstab?

No. And the filesystem it's complaining about is the root filesystem. I found this: https://gitlab.freedesktop.org/plymouth/plymouth/-/issues/88. I can confirm that once I enabled plymouth then `/var/log/boot.log` started being written to.
