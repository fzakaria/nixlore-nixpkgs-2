From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi NixOS Images log annoying info to all ttys.
Date: Tue, 28 Feb 2023 19:11:48 +0000
Message-ID: <218731.c1448719729@nixpkgs.nixlore.dev>
In-Reply-To: <218731@nixpkgs.nixlore.dev>
References: <218731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218731#issuecomment-1448719729
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you be more specific than "annoying info"? Are you talking about the kernel logs? Kernel logging to console is enabled by default and affects all platforms, not just Raspberry Pi as far as I know.

The Pi image does include a [higher console log level by default](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image-aarch64.nix#L14). You can adjust it in your config to your liking.
