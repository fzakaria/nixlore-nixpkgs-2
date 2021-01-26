From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 13:26:58 +0000
Message-ID: <98209.c767539852@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767539852
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would that even be possible if packages have colliding modules? Should be right, since every package is built with its own `agda.withPackages`?
> 
> Agda only complains when you actually try to use one of the colliding modules as far as I know.

That's how I understand it, too. But what I was trying to say is, that `agda.withAllPackages` wouldn't even fail because of ambiguous modules, unless a package, e.g. `cubical`, would already fail.
