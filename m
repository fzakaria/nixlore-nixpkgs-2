From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 22 Sep 2023 05:54:50 +0000
Message-ID: <252047.c1730841042@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1730841042
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On the panmirror issues: I'm inclined to strip all this out and accept visual mode will be broken for the moment. What do you think?
> 
> Absolutely. If it compiles, I'm all for it. But how does one do this?

Just remove the `panModules` bit, and where it copies the output to the source tree. It's not currently copying to the right location anyway so it shouldn't affect the build.

> > ```
> > 2. The file names for the patches no-longer reflect their function. Can you rename them more accurately?
> > ```
> 
> Can do, but which ones do you mean? `do-not-install-pandoc` looks like a complete misnomer to me, but the others are OK IMO.

Yes sorry, I mean `do-not-install-pandoc` should be renamed. Maybe `use-system-quarto`?
