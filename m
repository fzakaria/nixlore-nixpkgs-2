From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs creates native-lisp directories unconditionally
Date: Sat, 12 Aug 2023 14:12:29 +0000
Message-ID: <247804.c1675934198@nixpkgs.nixlore.dev>
In-Reply-To: <247804@nixpkgs.nixlore.dev>
References: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804#issuecomment-1675934198
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't really possible with the current handling of NIX_PROFILES see this comment: [#241518 (comment)](https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1641782032)

:+1:  yes, I hope it didn't sound like I feel antagonistic to your PR, I really hope that it lands because I do enjoy a clean `$HOME`. :smile: I more wanted to show that my proposed solution is necessary because invalid paths in `NIX_PROFILES` are pretty much inevitable.
