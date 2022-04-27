From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Wed, 27 Apr 2022 10:41:03 +0000
Message-ID: <170573.c1110849339@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1110849339
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have got the same error a few days ago, when reinstall my laptop in nixos-unstable channel. But it was easy to fix, Run `sudo install -dm700 /var/lib/bluetooth` and restart then it works. 
Maybe related with **systemd**. @dasJ
