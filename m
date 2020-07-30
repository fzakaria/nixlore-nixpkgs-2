From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 30 Jul 2020 04:51:07 +0000
Message-ID: <89453.c666106713@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-666106713
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Re: vend - somehow I updated the pr verbally but didn't push. I'd strongly prefer we don't block on vend upstream, since they're still not convinced that the PR is needed + they've literally rejected every PR I sent them related to nix functionality. If they do merge it I can flip the repos back, but it's not great odds.
> 
> If they are willing to accept the functionality but request changes we may need to update packages `vendorSha256` again?

I wonder if we just should maintain our own fork anyway. The package is quite simple and we cannot have upstream breaking our hashes if @r-ryantm makes a PR and somebody merges it without knowing the consequences. It could be simplified a lot i.e. removing some dependencies like command-line coloring which is not showed in many cases anyway. @c00w what do you think about a fork maintained in https://github.com/nix-community?
