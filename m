From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 05 Feb 2023 19:53:57 +0000
Message-ID: <119362.c1418249889@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-1418249889
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I have fixed two glaring typos (`$TEXMFDIST/share/texmf` instead of just `$TEXMFDIST` – glad I caught it before breaking LuaTeX!) and added an extra commit that avoids the ugly `/share/texmf`, at the price of an extra derivation. It should be good to merge, I think.
