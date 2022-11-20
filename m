From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: can only be installed into an EFI partition mounted /boot
Date: Sun, 20 Nov 2022 20:47:34 +0000
Message-ID: <202036.c1321239226@nixpkgs.nixlore.dev>
In-Reply-To: <202036@nixpkgs.nixlore.dev>
References: <202036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202036#issuecomment-1321239226
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @samueldr (You have a setup similar to mine and probably also have your boot directory mounted elsewhere)

Nah, `/boot` is hidden with gobohide :). I have a plain setup with the ESP mounted at /boot.

But I agree this is a deficiency and most likely requires fixing.
