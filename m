From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Tue, 31 Oct 2023 13:07:58 +0000
Message-ID: <257728.c1787186066@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1787186066
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arkivm, I'm quite new to the selenium ecosystem. I was just writing NixOS tests and they broke after a recent rebase on master. First hotfix solution was provided by @mweinelt and I was fine with it. Later I realized that the patch from this issue already provides a fix. But I'm not experienced enough here to say whether it's ready to be merged or not.

It looks this patch provides a more general solution (somehow getting the selenium-manager to work with Nix).
