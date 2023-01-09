From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.21, xorgxrdp: 0.2.9 -> 0.9.19
Date: Mon, 09 Jan 2023 16:38:52 +0000
Message-ID: <209509.c1375924012@nixpkgs.nixlore.dev>
In-Reply-To: <209509@nixpkgs.nixlore.dev>
References: <209509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209509#issuecomment-1375924012
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I rebooted after deploying (I've noticed before that xrdp can be iffy after restarts due to upgrades but never looked into figuring out why). 

It's weird that the `startwm.sh` should be required, I've not noticed that and the NixOS test succeeds as well. I'll look into it sometime this week, because that seems like a regression.
