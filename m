From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dottrace: init at 2021.3.3
Date: Thu, 01 Sep 2022 00:23:38 +0000
Message-ID: <163316.c1233585061@nixpkgs.nixlore.dev>
In-Reply-To: <163316@nixpkgs.nixlore.dev>
References: <163316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163316#issuecomment-1233585061
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it be worth changing this to `jetbrains.dottrace`?

I'm not sure. So far the jetbrains attrset contained only various IDEs. We could probably merge this package into jetbrains attrset in all-packages.nix, but I guess we need to ask other jetbrains maintainers beforehand. Moreover, this version of dottrace is already outdated and should be updated to 2022.1. I don't have enough time and motivation to push this package to completion right now, so, if you're interested, fill free to step in 🙂
