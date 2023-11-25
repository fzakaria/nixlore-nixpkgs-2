From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: firefox-wayland
Date: Sat, 25 Nov 2023 10:20:44 +0000
Message-ID: <252161.c1826273786@nixpkgs.nixlore.dev>
In-Reply-To: <252161@nixpkgs.nixlore.dev>
References: <252161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252161#issuecomment-1826273786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the same thing, I mean to build firefox without xorg dependencies leading to fewer dependencies.

This means having to build multiple flavors of the same package, because you would also want it cached. I'm not sure that the benefit outweighs the cost here.
