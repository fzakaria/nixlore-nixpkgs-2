From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox 6.1.22 fails to load libpulse.so
Date: Wed, 26 May 2021 08:49:50 +0000
Message-ID: <123851.c848591218@nixpkgs.nixlore.dev>
In-Reply-To: <123851@nixpkgs.nixlore.dev>
References: <123851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123851#issuecomment-848591218
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reprodue this issue. Needing to use VirtualBox for a meeting as well, I worked around by switching the VM's host audio driver to "ALSA Audio Driver", which seems to work well enough, as pulseaudio manages those as well, as far as I know.
