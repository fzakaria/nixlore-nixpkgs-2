From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: expose mkExtension
Date: Wed, 30 Jun 2021 11:58:03 +0000
Message-ID: <128521.c871340443@nixpkgs.nixlore.dev>
In-Reply-To: <128521@nixpkgs.nixlore.dev>
References: <128521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128521#issuecomment-871340443
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu & @talyz should we consider adding a `postPatch` argument to `mkExtension` to avoid things like this:

https://github.com/NixOS/nixpkgs/blob/f091739337022031ebeb14a8f1bc2ecfc76d14fc/pkgs/top-level/php-packages.nix#L269-L273

It seems like it could be helpful in general. If you like I could write a PR to do so.
