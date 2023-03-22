From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 11:21:03 +0000
Message-ID: <222376.c1479383060@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1479383060
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't view things exactly as zowoq. nixpkgs is here to provide utility, and Scalr is an important player in the Terraform ecosystem. Because we have a flat namespace here, there are some restrictions around name clashes, but we'll unlikely hit that with this provider.
> 
> Since we are building from source, it might be interesting to explore how we can scan the github tags on all the providers instead of querying the registry. That way it reduces the number of branches in the update code, and we could start supporting more registries.
> 
> @dylanmtaylor if the registry supports the same query methods as the official one, I'm happy to accept a PR at https://github.com/nix-community/nixpkgs-terraform-providers-bin

I love that you see that the Scalr provider would provide value here. Can we re-open this pull request so we can continue iterating on this idea? I don't know if it supports the same query methods since I just grabbed it from GitHub and built it that way, but it does work with the official Terraform client, so I imagine they at least partially reversed-engineered and implemented the TFC one. Perhaps you can help me with an investigation into that?

Thanks.
