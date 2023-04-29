From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: fix after recent update
Date: Sat, 29 Apr 2023 17:05:10 +0000
Message-ID: <213317.c1528830470@nixpkgs.nixlore.dev>
In-Reply-To: <213317@nixpkgs.nixlore.dev>
References: <213317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213317#issuecomment-1528830470
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask into this round: Does the nixos throttled module work for anyone here by default? On my T480s I need to add `systemd.services.lenovo_fix.path = [pkgs.kmod]` to not get a `throttled.py: FileNotFoundError: [Errno 2] No such file or directory: 'modprobe'` error.

I am wondering whether I should upstream that fix or whether my setup is somehow cursed (probably by me) and this is unnecessary for everyone else.
