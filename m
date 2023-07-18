From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swww: init at 0.7.3
Date: Tue, 18 Jul 2023 12:41:48 +0000
Message-ID: <227917.c1640139922@nixpkgs.nixlore.dev>
In-Reply-To: <227917@nixpkgs.nixlore.dev>
References: <227917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227917#issuecomment-1640139922
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this affected by https://github.com/Horus645/swww/issues/149?

Seems like I get a race condition when trying to set a default wallpaper in `hyprland.conf` when running `nixos-rebuild build-vm` (both in 0.7.3 and 0.8.1), so a systemd service could be useful if it fixes that.
