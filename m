From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sun, 16 Oct 2022 13:43:18 +0000
Message-ID: <195562.c1279972929@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279972929
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> converting everything into a docstrong on export seems very unnecessary

Likewise, having multiple longer code paths and a more complicated interface is unnecessary.
The "remainder" of those two statements is that performance of `toPretty` may be worse. That's a valid reason to come up with something more complicated than necessary. The goal of my comment was to provide a simple solution. If that's not good enough, we can settle for a fast and well-tested solution.
