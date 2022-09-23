From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 23 Sep 2022 08:31:35 +0000
Message-ID: <192285.c1255935736@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1255935736
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Installing a frontend can be done with pleroma_ctl, but the RELEASE_COOKIE environment variable has to be set manually.
> > 
> > 
> > Well, yeah, that works. But it is not really great that the user has to set up the state to get a usable setup.
> 
> This problem might be difficult to solve without adding a new module for Akkoma.
> 
> Such a module could allow the user to specify the frontends, defaulting to `pleroma-fe` and `admin-fe` as built from the store.

My first attempt at packaging the frontend: https://github.com/illdefined/nixpkgs/commit/b9ed43e222246df9b52674fc43b11d07eb9b9108

I was not sure about the canonical way of integrating it with the rest of the Nix packages.

`admin-fe` appears to be built‐in, but there is `masto-fe` and `firebird-fe`.
