From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Fri, 25 Dec 2020 07:31:26 +0000
Message-ID: <107537.c751197384@nixpkgs.nixlore.dev>
In-Reply-To: <107537@nixpkgs.nixlore.dev>
References: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537#issuecomment-751197384
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aw man I did not know that if you stop systemd-resolved it will resolve normally. I removed the symlink `/etc/systemd` and created a new directory there, copied everything from `/etc/static/systemd` to there, manually edited systemd-resolved.service, and ran `systemctl daemon-reload` and after that restarted systemd-resolved.

@jopiter's method is definitely more superior.
