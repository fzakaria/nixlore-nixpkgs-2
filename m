From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Mon, 05 Jul 2021 10:16:53 +0000
Message-ID: <127925.c873993578@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-873993578
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, no. My first bet if you're sure there's no EFI involved is to `nixos-rebuild boot --install-bootloader` -- but that'll only work for whatever your system config currently tries to install, not any remnants that might be lying around not reflected by your system config.
