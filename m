From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.poetry is broken on unstable
Date: Mon, 19 Dec 2022 15:10:36 +0000
Message-ID: <204494.c1357813362@nixpkgs.nixlore.dev>
In-Reply-To: <204494@nixpkgs.nixlore.dev>
References: <204494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204494#issuecomment-1357813362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this be fixed on stable once #206127 lands?

No, unrelated as you observed correctly.
This issue will be fixed once https://github.com/NixOS/nixpkgs/pull/205370 lands in master.

> I realise that "`poetry` broken on stable" is distinct in two ways from "`python310Packages.poetry` broken on unstable" that this issue is about, but I couldn't find any other relevant issue with discussion...

Yes, https://github.com/NixOS/nixpkgs/pull/206127 will fix `pkgs.poetry` in 22.11.
You could open a new issue or comment on that PR.
