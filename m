From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Tue, 22 Nov 2022 23:54:50 +0000
Message-ID: <195777.c1324378856@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1324378856
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the "fix": `sudo systemctl restart systemd-udev-trigger.service`
