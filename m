From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Tue, 22 Jun 2021 22:09:19 +0000
Message-ID: <127707.c866370059@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-866370059
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why can't we revert those cases where `python3Packages` incorrectly use versioned attributes, instead of reverting things like this that are totally valid uses of them?  Either way, we evidently can't always catch these things before they make get merged, but by choosing to revert the versioned attributes entirely, rather than only improper uses of them, we're just making things needlessly harder (and evaluation needlessly more complex) for legitimate uses of non-default Python package verisons.
