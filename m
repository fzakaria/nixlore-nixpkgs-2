From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samuela packages: add mandatory PR notice
Date: Fri, 05 Aug 2022 00:52:32 +0000
Message-ID: <185079.c1205921870@nixpkgs.nixlore.dev>
In-Reply-To: <185079@nixpkgs.nixlore.dev>
References: <185079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185079#issuecomment-1205921870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On multiple occassions I came by the CUDA maintainers room on Matrix and mentioned that a python-updates run was commencing. That happened with the intention that all of you could take a look at the changes.
I explicitly mentioned you when I noticed jax/jaxlib needed an update to handle the numpy update, but you don't seem to be reachable via Matrix the last month.

Python-updates tooling touches all packages that have a default.nix below `pkgs/development/python-modules/`, see Jon's comment here: https://github.com/NixOS/nixpkgs/pull/185079#issuecomment-1204754136. If there is a new version for any of these packages the tooling *will* touch it.

I think we talked about missing ofborg review requests on these PRs, which are likely due to the absolute number of maintainers exceeding the possible number of reviewers on the PR, which is 15 iirc.
