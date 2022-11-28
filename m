From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 10:30:19 +0000
Message-ID: <203415.c1328853111@nixpkgs.nixlore.dev>
In-Reply-To: <203415@nixpkgs.nixlore.dev>
References: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415#issuecomment-1328853111
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps instead of building authorized_keys injection into this it could be parsed from a kernel command-line parameter

Same problem when I tried to pass authorized_keys as kernel command-line parameter. Finally, base64 encode ssh key and decode it in systemd service.
https://github.com/mlyxshi/kexec/blob/main/kexec.nix
