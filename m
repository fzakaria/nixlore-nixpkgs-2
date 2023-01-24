From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Tue, 24 Jan 2023 08:54:01 +0000
Message-ID: <201677.c1401572214@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-1401572214
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `nixos-install`, it should work just fine as that should set the magic env var.

You should only hit this bug if you're trying to switch bootloaders.
