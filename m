From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: exit status 1 nixos-rebuild fails
Date: Thu, 15 Jun 2023 15:03:37 +0000
Message-ID: <223579.c1593246037@nixpkgs.nixlore.dev>
In-Reply-To: <223579@nixpkgs.nixlore.dev>
References: <223579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223579#issuecomment-1593246037
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that this is exclusive to machines with mounted `/boot` either. I am experiencing the same issue on a machine with a BTRFS root, `/boot` being a normal directory and `/boot/efi` an ESP mount.
