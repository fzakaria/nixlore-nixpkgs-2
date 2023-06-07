From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: always output in unified format
Date: Wed, 07 Jun 2023 09:59:41 +0000
Message-ID: <223966.c1580352198@nixpkgs.nixlore.dev>
In-Reply-To: <223966@nixpkgs.nixlore.dev>
References: <223966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223966#issuecomment-1580352198
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For patches in context format? Of course, but those aren't consumable by the standard patch phase.

Which format is that again? I'm quite sure `patchPhase` can apply non-unified patches. For example I recently removed [this patch](https://github.com/NixOS/nixpkgs/blob/912f73adf53250a2e2dfab56d15557b9b0ff530e/pkgs/tools/misc/grub/symlink.patch), which was in RCS diff format.
