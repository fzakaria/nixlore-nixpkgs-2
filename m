From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Mon, 03 Apr 2023 17:22:19 +0000
Message-ID: <222376.c1494702307@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1494702307
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I messaged Scalr via one of my contacts there from work and asked if they would consider publishing to TFC.
> 
> Until we have an answer about this I don't see that we need to discuss anything TBH, if it does get added to the registry then there really isn't any reason to make changes here.
> 
> That said I will comment on two things:
> 
> > One would be to split the fat providers.json into one JSON per provider + a builtins.readDir to load them all.
> 
> I've thought about this before. I've found make changes across all of the providers to be very easy with everything in one file, I'd be strongly opposed to splitting it up.
> 
> > See how each provider can expose an updateScript, so we don't have to maintain our own github actions script.
> 
> The action just runs all of the updateScripts at once.

I feel like this is okay to share here. I reached out to Ryan @ scalr and got this response today:

Hi Dylan.

Apologies for the delay. The team is planning on adding Scalr to the registry. I'll let you know when we have an ETA on it.

Thanks,
Ryan
