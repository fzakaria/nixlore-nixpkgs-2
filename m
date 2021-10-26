From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/binfmt: systemd-binfmt does not have a reload trigger on /etc/binfmt.d/nixos.conf
Date: Tue, 26 Oct 2021 12:19:28 +0000
Message-ID: <136499.c951882070@nixpkgs.nixlore.dev>
In-Reply-To: <136499@nixpkgs.nixlore.dev>
References: <136499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136499#issuecomment-951882070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we use the upstream unit for binfmt so this should probably be reported upstream https://github.com/NixOS/nixpkgs/blob/86ef6baf5d5f6869f163bc39d261c9c82fb164ed/nixos/modules/system/boot/binfmt.nix#L277
