From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix inverted link32 check
Date: Sun, 20 Dec 2020 15:40:14 +0000
Message-ID: <107253.r556028354@nixpkgs.nixlore.dev>
In-Reply-To: <107253@nixpkgs.nixlore.dev>
References: <107253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107253#pullrequestreview-556028354
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This returns zero if the output of the arithmetic expression if nonzero

Oof.

Might be worth documenting that funny little quirk in a comment; I don't think anyone who hasn't personally been bitten by this would expect that to happen.

I can confirm that wineWowPackages build again with this patch applied!

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
