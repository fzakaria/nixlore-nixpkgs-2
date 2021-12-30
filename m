From: "floyza" <floyza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failed with systemd-boot
Date: Thu, 30 Dec 2021 18:40:00 +0000
Message-ID: <151177.c1003141417@nixpkgs.nixlore.dev>
In-Reply-To: <151177@nixpkgs.nixlore.dev>
References: <151177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151177#issuecomment-1003141417
X-GitHub-Login: floyza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching from systemd-boot to grub to successfully rebuild my system and then running `nix-collect-garbage -d`, the problem is fixed and I am able to switch back to systemd-boot.
