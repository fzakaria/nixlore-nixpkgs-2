From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 12:07:44 +0000
Message-ID: <98209.c767500571@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767500571
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just reread that thread and now think it would be a bit weird to put this in the agda infrastructure test

I can also pull this part out of the nixos test and _only_ have it in `passthru.tests`. Is that good?

> > > so that it is put in any package made with `agdaPackages.mkDerivation`
> > 
> > 
> > Ah so would you only test in every package individually whether it could be built?
> 
> The tests for every package would test if every other package compiled.

Which is fine because compiled packages are cached, I guess?
