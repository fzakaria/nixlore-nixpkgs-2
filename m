From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 04:15:14 +0000
Message-ID: <127736.c871082420@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-871082420
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was thinking of splitting oil into "oil-uninteractive" and oil that includes interactiveness.
> 
> Why not follow bash and bashInteractive?

My thinking was that it forces users to make a decision to choose the interactive version (which should be what they want in 99% of the cases). I thought making interactive the default would make more sense. IMO the only time you really want non interactive is when you care about an additional dependency to readline (I can't think of anybody choosing this version except for a potential use in stdenv, I could be wrong though).
