From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Examples in NixOS options manual do not escape attribute names
Date: Sat, 15 Oct 2022 10:42:00 +0000
Message-ID: <195562.c1279717828@nixpkgs.nixlore.dev>
In-Reply-To: <195562@nixpkgs.nixlore.dev>
References: <195562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195562#issuecomment-1279717828
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to solve the problem for all renderers at once

+1000. If I understand correctly, you're suggesting that non-`_type`d defaults and examples be rendered as `literalExpression`s by the time they reach `options.json`? This seems perfect as there is no transition needed for out-of-tree renderers (since they already should support `literalExpression`s), and they can progressively drop support for non-`_type` values if we make this a guarantee.
