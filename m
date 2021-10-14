From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Thu, 14 Oct 2021 04:46:54 +0000
Message-ID: <141229.c942943418@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-942943418
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure exactly what we are trying to achieve with "core" packages though. The average R user should have all their packages working? We can update the package set with the current state in master? Personally, I would just fix any packages I use, and any packages that people asked for in a PR or issue, but just once. That will cover the most popular packages without fixing everything.

Core packages wouldn't be useful until we're generating automatic update PRs, they would form one necessary checks. Apart from that the concept probably isn't that useful. With hydra giving us good visibility of the ecosystem we can now aim to keep the failure rate low (currently 94% building!) when we consider doing a manual merge.

> How would we collect those requests (and make sure they are not missed)?

Github issues are probably the best way.

> In nixpkgs, they are very easy to miss. Adding documentation to mention certain maintainers when opening an issue may help.

I should notice anything that mentions rPackages, but certainly pinging maintainers would be the most reliable way. We currently do not have an R team (https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix) and if we were to document anything we should create one rather than mentioning specific individuals to make it easier to adjust in future.

> The other option is to add some kind of email contact to the Nix R language documentation. 

I don't think we should go down this path, the community is centered around github rather than email.
