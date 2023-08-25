From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Fri, 25 Aug 2023 14:37:28 +0000
Message-ID: <251008.c1693466575@nixpkgs.nixlore.dev>
In-Reply-To: <251008@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#issuecomment-1693466575
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we kind of agree on the intents and goals, I think, we need to discuss how to enrich the existing data.

My idea is that we will have folks who won't be able to declare their "primary/available" architectures, therefore, we will have a period of incomplete metadata. Though, we need to coordinate pinging everyone to add their metadata somehow.

I believe we only need to design the way to add yourself in the lists, I don't know if we want to have denormalized or normalized lists for that, e.g. a list of maintainers per platform primary/available, a maintainer that contains a list of architectures. Open to ideas here.

Once we get the design right, fix the type checking, add a script to know who is missing for the metadata (i.e. a maintainer with no primary platform), we can have a mergeable prototype IMHO?

Then, I would suggest we can open up work on exploiting the metadata, be it for ZHF, or our own PR automation, etc.

Would this plan make sense to you, folks?
