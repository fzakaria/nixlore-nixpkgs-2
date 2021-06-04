From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Fri, 04 Jun 2021 18:28:14 +0000
Message-ID: <125600.c854921706@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-854921706
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, note that even on another attempt a year back `anbox session-manager` never worked for me. I was using the same ocmmand `anbox-application-manager` aliases to.

Launching the first anbox app from a fresh boot/session *may* take some time, as it has to start the container too. Anbox assumes on a modern system it takes "up to 10 seconds". The assumption was changed to 100 seconds, similar to what postmarketOS does.
