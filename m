From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Mon, 09 Oct 2023 19:06:26 +0000
Message-ID: <254264.c1753521360@nixpkgs.nixlore.dev>
In-Reply-To: <254264@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#issuecomment-1753521360
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amesgen does this work for you on NixOS?

Yes, it works well for my Raise, but I have to reboot after installing it for the first time before it works; otherwise, I get behavior similar to what you describe. Maybe it is enough to restart some udev-related services (but just restarting `systemd-udevd.service` does not do it) in order to get away without rebooting.
