From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/binfmt: systemd-binfmt does not have a reload trigger on /etc/binfmt.d/nixos.conf
Date: Tue, 26 Oct 2021 22:15:59 +0000
Message-ID: <136499.c952369195@nixpkgs.nixlore.dev>
In-Reply-To: <136499@nixpkgs.nixlore.dev>
References: <136499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136499#issuecomment-952369195
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we use the upstream unit for binfmt so this should probably be reported upstream

isn't `X-Restart-Triggers` a uniquely nixos feature? This seems like a nixos issue considering that it's expected that config changes trigger service restarts upon a switch, but that's not really how other distros work at all - except for maybe some services that explicitly support hot config reloading or something
