From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Mon, 28 Jun 2021 06:34:52 +0000
Message-ID: <97305.c869401253@nixpkgs.nixlore.dev>
In-Reply-To: <97305@nixpkgs.nixlore.dev>
References: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305#issuecomment-869401253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still get something similar on unstable if I kill the machine while it's booting. Start a blank NixOS VM and kill the VM when systemd takes over in stage 2, and that VM will not have valid users upon reboot.

What does the file look like in this case?
