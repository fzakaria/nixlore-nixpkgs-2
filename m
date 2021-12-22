From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Check nixpkgs overlays argument types
Date: Wed, 22 Dec 2021 18:24:36 +0000
Message-ID: <151748.c999778568@nixpkgs.nixlore.dev>
In-Reply-To: <151748@nixpkgs.nixlore.dev>
References: <151748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151748#issuecomment-999778568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I don't think we should be using `assert` for input validation, because the error messages printed for those are needlessly complicated, and generally "assertions" are supposed to be about invariants within a component rather than input validation. I guess the latter could be debated, but the first one is a deal breaker.
