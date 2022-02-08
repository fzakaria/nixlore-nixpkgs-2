From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphene: disable failing tests on Python 3.10
Date: Tue, 08 Feb 2022 11:46:18 +0000
Message-ID: <158585.c1032520317@nixpkgs.nixlore.dev>
In-Reply-To: <158585@nixpkgs.nixlore.dev>
References: <158585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158585#issuecomment-1032520317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 158585` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python310Packages.django-graphiql-debug-toolbar: log was empty
- python310Packages.graphene-django: log was empty

1 package built:

- python310Packages.graphene
