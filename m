From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Sun, 27 Jun 2021 21:13:24 +0000
Message-ID: <97305.c869224516@nixpkgs.nixlore.dev>
In-Reply-To: <97305@nixpkgs.nixlore.dev>
References: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305#issuecomment-869224516
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get something similar on unstable if I kill the machine while it's booting. Start a blank NixOS VM and kill the VM when systemd takes over in stage 2, and that VM will not have valid users upon reboot.
