From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 09:01:36 +0000
Message-ID: <178345.c1204971584@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204971584
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is _possible_ to restore backlight in the initrd

but not really useful, especially considering that one of the main uses for seeing what the initramfs is doing is seeing an encryption passphrase prompt (and if the filesystem hasn't been decrypted yet, it's not possible...)
