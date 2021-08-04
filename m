From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 22:32:11 +0000
Message-ID: <132617.c893017971@nixpkgs.nixlore.dev>
In-Reply-To: <132617@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#issuecomment-893017971
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you also plan to support `inputsFrom` (and potential other features that I am unaware of) from `mkShell`?

No. I'd like the feature set to be very minimal. I think expanding out a dependency list from a given package can be handled by a library function instead.

I see the necessary support: $PATH, environment variables and maybe hooks.

Other support should be composable ontop of this minimal shell implementation.
