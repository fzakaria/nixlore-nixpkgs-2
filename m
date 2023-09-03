From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-ovmf: broken symlink for `OVMF_*.fd` on `aarch64-linux`
Date: Sun, 03 Sep 2023 03:52:40 +0000
Message-ID: <252927.c1703999677@nixpkgs.nixlore.dev>
In-Reply-To: <252927@nixpkgs.nixlore.dev>
References: <252927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252927#issuecomment-1703999677
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried using `/run/libvirt/nix-ovmf/AAVMF_CODE.fd`? Those, as you've discovered, are what we build on aarch64 and what you should be using.

Oh yes, sorry. I forgot to mention, I am using `/run/libvirt/nix-ovmf/AAVMF_CODE.fd` since I'm on aarch64. I created this issue for the _broken symlink for OVMF_. Everything else works as intended. :)

I don't use `OVMF_*.fd` on aarch64 but someone might use it for emulating x86. So a broken symlink should either be fixed with the correct file or dropped altogether to signal that it is not present. Again, this decision, I leave it to the maintainers since I already have `AAVMF_*.fd` working for me and `OVMF_*.fd`, present or absent (_on aarch64_), doesn't really affect **me** (it may affect others though).
