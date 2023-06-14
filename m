From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 17:30:45 +0000
Message-ID: <237780.c1591711399@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1591711399
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! Did not know you can do it that way :)

It should really be the default way people use, so we don't proliferate rarely-used "examples", and to make it more obvious that the platforms can be customised.  In future, I'd like to clear out `pkgsCross` and point people towards this way instead for most purposes.

> Is it the same thing you observe? That one should be easy to track down in `gcc/master`.

Yes
