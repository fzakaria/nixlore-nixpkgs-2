From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Sun, 24 Oct 2021 08:49:22 +0000
Message-ID: <141229.c950285886@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-950285886
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jbedo, is it much work to set up maintainers?

Not hard to setup maintainers, and we could take the opportiunity to also capture licenses and descriptions (for maintained packages).

> Would non-building unmaintained packages be automatically marked as broken?

At this stage I'd rather leave unmaintained as they are. There's quite a bit of low hanging fruit at the moment which we need logs to find, and it'd give an idea of how long broken packages remain broken (some will get fixed or removed from CRAN after a period of time).
