From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Tue, 29 Dec 2020 21:59:23 +0000
Message-ID: <104205.c752255379@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205#issuecomment-752255379
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be enough to just drop the line `linux_distro_name = platform.linux_distribution()[0].lower()` in `cura_app.py`. It does not seem that the assigned variable `linux_distro_name` is used anywhere.

@prusnak -- FWIW, I've gotten a report (from @leenaars) that merely patching out that variable results in an executable that starts up successfully, but doesn't correctly operate past that point.
