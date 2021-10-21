From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.hydras: 0.4 -> 0.5
Date: Thu, 21 Oct 2021 07:12:21 +0000
Message-ID: <142071.c948323090@nixpkgs.nixlore.dev>
In-Reply-To: <142071@nixpkgs.nixlore.dev>
References: <142071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142071#issuecomment-948323090
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In mathcomp there are two additional packages: a `mathcomp-single` package and a `mathcomp` meta-package, additionally all packages inside mathcomp are co-generated, i.e. there is a nix function that builds derivations:

This setup might be a bit heavy for simple monorepos like Hydras & Co. packages or zorns-lemma + topology but it might be useful to write generic support for that kind of monorepo anyway (where individual packages can be built with Dune and the entire repository can be built as a single unit with `coq_makefile`). The only difficulty I see is accommodating packages being added or migrated to a monorepo (and still supporting building versions before that).
