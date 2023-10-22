From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Sun, 22 Oct 2023 17:03:43 +0000
Message-ID: <258650.c1774145944@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1774145944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if I don't want my packages to be trapped in this experimental feature? It doesn't solve any problem for me personally, so it can only create new ones like ~~breaking [this fancy prepare-commit-msg hook](https://gist.github.com/SuperSandro2000/77439b7eb5f7a0da6967524190a4ce8f) I am using for a year~~ (turns out I was confusing things) or it will likely break brittle update scripts ([like the one for ArchiSteamFarm](https://github.com/NixOS/nixpkgs/commit/c781bd7a53cf38594292e310a22e14a565d8a746) which are already pretty hard to test and I honestly don't know if it would work for r-rynatm even.
