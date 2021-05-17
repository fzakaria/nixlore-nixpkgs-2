From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.topology: init
Date: Mon, 17 May 2021 06:48:27 +0000
Message-ID: <122365.c842051845@nixpkgs.nixlore.dev>
In-Reply-To: <122365@nixpkgs.nixlore.dev>
References: <122365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122365#issuecomment-842051845
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CohenCyril Right, though it appears that the dependency is in the same repository, so should I make a new coqPackage called `zorns-lemma` and use this as the source, or is there something similar done elsewhere in `coqPackages`?

As of `coq/topology` version `8.12`, zorns lemma is not in the same repo.

As for future releases, we should wait and see if the maintainers of the packages really wish to make two packages in the same repo. If so, it would amount to provide the right instructions for `dune`.
