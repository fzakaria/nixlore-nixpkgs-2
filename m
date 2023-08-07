From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add schemes "with docs"
Date: Mon, 07 Aug 2023 19:26:35 +0000
Message-ID: <247364.c1668456368@nixpkgs.nixlore.dev>
In-Reply-To: <247364@nixpkgs.nixlore.dev>
References: <247364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247364#issuecomment-1668456368
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer including the docs by default and making the interface for removing them less clunky

That seems excessive: the docs of scheme-full are huge and some packages have texlive as build time dependency, so we'd have to add overrides everywhere.

In the meanwhile, an alternative could be to ship `scheme-full-with-docs` only... ? I can't think of another way to get the binary cache at the moment. (I suppose we agree that we don't care about the source containers.)
