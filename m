From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-generate-config does not generate keyboard driver
Date: Tue, 21 Oct 2025 01:49:20 +0000
Message-ID: <206791.c3424351740@nixpkgs.nixlore.dev>
In-Reply-To: <206791@nixpkgs.nixlore.dev>
References: <206791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206791#issuecomment-3424351740
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

usbhid and hid_generic are always added
https://github.com/NixOS/nixpkgs/blob/ea15dc69dec5ca7dec078e5ee3446388208e1c32/nixos/modules/system/boot/kernel.nix#L361-L362
