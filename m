From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Tue, 22 Jun 2021 20:19:59 +0000
Message-ID: <127707.c866305516@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-866305516
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda isn't forcing every package that needs sqlalchemy 1.3.x to do its own seperate override going to be horrible for eval times?  I strongly disagree with versioned attributes for widely used, backwards-incompatible packages being an antipattern.
