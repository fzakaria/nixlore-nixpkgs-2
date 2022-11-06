From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some systemd timers don't start until systemd restart
Date: Sun, 06 Nov 2022 14:51:33 +0000
Message-ID: <199708.c1304818707@nixpkgs.nixlore.dev>
In-Reply-To: <199708@nixpkgs.nixlore.dev>
References: <199708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199708#issuecomment-1304818707
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-gc and nixos-upgrade doesnt run until I do a nixos-rebuild, WakeSystem wakes up the system at the specified time even though the timer doesn't trigger. There could be something wrong with their definitions, but I haven't changed my config and they used to be working before the commit I mentioned.
