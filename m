From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Fri, 11 Dec 2020 07:11:13 +0000
Message-ID: <106409.c743019431@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-743019431
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people on 20.09 that want Stellaris to work while whatever problems are ironed out (not sure about CK) here's some `sed` magic.

1. Right click -> Properties -> (General) -> Set Launch Options
2. Put in `echo "%command%" | sed 's/dowser/stellaris/' | sh`
3. The game should just start, bypassing the launcher entirely.
