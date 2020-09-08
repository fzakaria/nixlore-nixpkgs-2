From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/raspberrypi-builder: fix cross using buildPackages"
Date: Tue, 08 Sep 2020 18:11:52 +0000
Message-ID: <97462.c689048925@nixpkgs.nixlore.dev>
In-Reply-To: <97462@nixpkgs.nixlore.dev>
References: <97462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97462#issuecomment-689048925
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks. I'm not sure what's the right way to fix it for both though. Maybe @matthewbauer can help.

Btw you should target master and cherry-pick to  `release-20.09` branch after it's merged.

Edit: similar fix for uBoot builder - 03ae0c0fe23c051e984ddfe63696dc722a45b73c
