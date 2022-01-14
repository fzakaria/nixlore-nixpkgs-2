From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Fri, 14 Jan 2022 23:17:24 +0000
Message-ID: <155017.c1013536357@nixpkgs.nixlore.dev>
In-Reply-To: <155017@nixpkgs.nixlore.dev>
References: <155017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155017#issuecomment-1013536357
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming nitpick: is this about *boot* or about the *network* being considered online? I think systemd calls a similar setting *RequiredForOnline* [systemd.network](https://www.freedesktop.org/software/systemd/man/systemd.network.html)

Might also want to make sure this works if `systemd-networkd` is enabled instead of the scripted backend.
