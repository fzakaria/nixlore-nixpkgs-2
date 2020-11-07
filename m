From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Sat, 07 Nov 2020 08:10:51 +0000
Message-ID: <102594.c723416510@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#issuecomment-723416510
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I have tried rebooting to fix this, it did not help. And yes, it’s not related to this PR but to `nixos-unstable` branch, something is broken there.

About applying a patch. It was git (`git apply`) that was failing to apply the patch on top of `nixos-20.09`, no reboot would help with this.
