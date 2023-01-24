From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Tue, 24 Jan 2023 14:05:20 +0000
Message-ID: <201677.c1402003626@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1402003626
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Total user error. After `nixos-install` and restarting the VM I was failing to unmount the NixOS installer ISO, so my attempt to `nixos-rebuild switch` was on the installer environment, not the actual generated one. Many apologies for the noise.
