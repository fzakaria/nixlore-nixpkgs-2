From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sat, 03 Dec 2022 20:16:07 +0000
Message-ID: <204303.c1336250558@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336250558
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are the Darwin frameworks hidden away in a subset anyways? 

I don't believe they are hidden, properly speaking. Anyone can access them by the cumbersome inherit mechanism.
The problem to me is the magic behind them and that huge amount of `if isDarwin then [ Security OpenGL Metal ... ] `

> If there's no good reason for it, we might want to consider just adding them to the top-level.

This is a bit personal and preciousness-y, but I do not like the currently huge top-level file and its propensity to scramble the asciibetical ordering.
