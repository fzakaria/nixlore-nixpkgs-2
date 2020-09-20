From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add jdk11 jre and headless jre
Date: Sun, 20 Sep 2020 10:58:18 +0000
Message-ID: <98275.c695773487@nixpkgs.nixlore.dev>
In-Reply-To: <98275@nixpkgs.nixlore.dev>
References: <98275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98275#issuecomment-695773487
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would be perfectly happy to just use the jdk as the 'default jre'.

Oh, I see now #89731 was already merged, taking this exact approach. I'm happy to close this one. (I think there's some value in the jre.nix, but if we're not really going to use it in nixpkgs ourselves perhaps it shouldn't be in there)
