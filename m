From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Mon, 01 Aug 2022 20:44:22 +0000
Message-ID: <149241.c1201701415@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1201701415
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR allows for unlocking with a hardware FIDO key that requires a pin, but AFAIK only works with one disk. @peterwilli brought up the use case for unlocking multiple disks, which adds complexity to the unlocking script. I believe it may be a better idea to let systemd handle all of this in initrd. I know systemd in initrd for NixOS is quite new though and not fully functional (see PR https://github.com/NixOS/nixpkgs/pull/179823).
