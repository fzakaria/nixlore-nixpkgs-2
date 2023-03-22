From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 11:08:21 +0000
Message-ID: <222376.c1479364732@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1479364732
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't view things exactly as zowoq. nixpkgs is here to provide utility, and Scalr is an important player in the Terraform ecosystem. Because we have a flat namespace here, there are some restrictions around name clashes, but we'll unlikely hit that with this provider.

Since we are building from source, it might be interesting to explore how we can scan the github tags on all the providers instead of querying the registry. That way it reduces the number of branches in the update code, and we could start supporting more registries.

@dylanmtaylor if the registry supports the same query methods as the official one, I'm happy to accept a PR at https://github.com/nix-community/nixpkgs-terraform-providers-bin
