From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The rust writer is broken on darwin
Date: Tue, 08 Jun 2021 16:02:00 +0000
Message-ID: <126182.c856897459@nixpkgs.nixlore.dev>
In-Reply-To: <126182@nixpkgs.nixlore.dev>
References: <126182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126182#issuecomment-856897459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be independent of GHC entirely:

<https://github.com/NixOS/nixpkgs/blob/f2f583eceb7b6ab9a7f0c9b14dfaac9d0b059a10/pkgs/build-support/writers/test.nix#L32-L36>

The only relation to GHC is probably that I mistook the error for one coming from GHC initially, but this is not the case (`tests.writers` doesn't allow building the writers individually what confused me).
