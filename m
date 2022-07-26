From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mygui: 3.4.0 -> 3.4.1
Date: Tue, 26 Jul 2022 06:18:20 +0000
Message-ID: <182905.c1195052282@nixpkgs.nixlore.dev>
In-Reply-To: <182905@nixpkgs.nixlore.dev>
References: <182905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182905#issuecomment-1195052282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this update broke the ogre backend. We currently pin ogre 1.9, but ogre 1.12 is needed. I tried to address those breakages in this branch: https://github.com/Mic92/nixpkgs/commits/mygui-3.4.1
but I got stuck with new unrelated errors after bumping rigsofrods...

I would suggest we either mark all packages that use the current mygui that are not compatible with ogre 1.12 as broken or fix the issues.
