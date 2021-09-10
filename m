From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Fri, 10 Sep 2021 19:29:10 +0000
Message-ID: <119110.c917157182@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-917157182
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Other than that does anybody know how to add documentation for a service? (see my attempt in the comment above).
> > Or should we just add a section to the NixOS manual?
> 
> Check with `description = literalExample ''`

I couldn't get it to work at `services.peertube`. It just seems to work in the inner options probably because `services.peertube` is not created using `mkOption`. Or did you somehow get it to work? Then maybe you could add some example.
