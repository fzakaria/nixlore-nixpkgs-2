From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Steam] Dota fails to launch after Jan 31 update
Date: Tue, 01 Feb 2022 01:45:04 +0000
Message-ID: <157614.c1026398767@nixpkgs.nixlore.dev>
In-Reply-To: <157614@nixpkgs.nixlore.dev>
References: <157614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157614#issuecomment-1026398767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is even worth the time to bother with steam in nixpkgs? Steam appears to be an endless time-sink, especially when the flatpak works. Is there any advantage to nixpkgs steam over the flatpak?

We would need data. But my guess is that the difference would be minimal. I would almost be in favor of just wrapping `steam` into a script which launches flatpak
