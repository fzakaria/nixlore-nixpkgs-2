From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python35: remove
Date: Sat, 15 Aug 2020 02:16:45 +0000
Message-ID: <95305.c674334516@nixpkgs.nixlore.dev>
In-Reply-To: <95305@nixpkgs.nixlore.dev>
References: <95305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95305#issuecomment-674334516
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the original PEP, https://www.python.org/dev/peps/pep-0478/ , the final release was meant to be out almost a month ago, I don't think we should hold our breath.

Also a lot of "core" packages, that you want to bring in through nixpkgs (E.g. pandas), no longer build.

Not to mention that 0 caching makes it very painful to use this package set.
