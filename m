From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Wed, 19 Oct 2022 18:39:30 +0000
Message-ID: <196624.c1284424435@nixpkgs.nixlore.dev>
In-Reply-To: <196624@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#issuecomment-1284424435
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still against deleting the polymc package for now, and *strongly* against doing so on stable.

- Having marked the polymc package as insecure serves the purpose of informing users of the situation, and letting make their own decision
- People are free to opt-in into using polymc if they choose to trust its developer(s)
- We can still remove the polymc package once everybody has moved on
- The polymc package does not need any to have any maintainers for now.
- I'm not sure whether we have a formal stability policy for the stable channels, but I'd consider deleting package attributes an absolute no-go.
