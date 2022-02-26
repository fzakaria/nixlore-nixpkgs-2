From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modprobe: install systemd's modprobe options
Date: Sat, 26 Feb 2022 17:10:42 +0000
Message-ID: <161391.c1052327762@nixpkgs.nixlore.dev>
In-Reply-To: <161391@nixpkgs.nixlore.dev>
References: <161391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1052327762
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I'm not the only one who didn't think the explicit `ip link add` was necessary:

https://github.com/NixOS/nixpkgs/blob/c9fa03136ad26fab9c5d4d62c57fc26e2d5dc9e5/nixos/modules/services/security/hologram-agent.nix#L38
