From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.data-accessor-template
Date: Wed, 03 May 2023 21:20:58 +0000
Message-ID: <229736.c1533766712@nixpkgs.nixlore.dev>
In-Reply-To: <229736@nixpkgs.nixlore.dev>
References: <229736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229736#issuecomment-1533766712
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, 3 May 2023, Jack Leightcap wrote:

>   Idea for solution
> 
> At this point the transitive inclusion in of older dependencies seems non-ideal.
> template-haskell-compat seems suited to this task of providing shims to the older definitions, but
> I've never used this package and am unsure about how to add this as a dependency.

I do not use TemplateHaskell myself.

If you know how to solve the problems, I am happy to apply a patch that 
allows for newer versions of template-haskell or template-haskell-compat.
