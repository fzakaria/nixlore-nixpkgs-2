From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacemouse support for Blender?
Date: Thu, 30 Jul 2020 06:37:14 +0000
Message-ID: <94191.c666157466@nixpkgs.nixlore.dev>
In-Reply-To: <94191@nixpkgs.nixlore.dev>
References: <94191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94191#issuecomment-666157466
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The software is here http://spacenav.sourceforge.net/ and it seems like `spacenavd` would need to run as a NixOS service and `libspnav` would need to be made available to Blender at build-time and run-time. Right?


Correct. I would suggest packaging `spnavcfg` too for GUI configuration.
