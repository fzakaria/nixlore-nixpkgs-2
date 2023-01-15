From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: include a substitutable copy of the manual
Date: Sun, 15 Jan 2023 20:57:33 +0000
Message-ID: <210966.c1383251056@nixpkgs.nixlore.dev>
In-Reply-To: <210966@nixpkgs.nixlore.dev>
References: <210966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210966#issuecomment-1383251056
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not entirely sure, to be honest? installer options will be mostly useful for people hacking on the installer, not for more general use. unlike the qemu options that are very useful for `nixos-rebuild build-vm`.

dunno. don't want to decide this; we'd just add the appropriate manual to the installer as it seems to be the least fragile and most contained option.
