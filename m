From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: convert single R package DESCRIPTION into a nix derivation
Date: Wed, 19 Jan 2022 23:11:37 +0000
Message-ID: <155752.c1016955455@nixpkgs.nixlore.dev>
In-Reply-To: <155752@nixpkgs.nixlore.dev>
References: <155752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155752#issuecomment-1016955455
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It cannot: the script relies on the repository index and does not read the DESCRIPTION files in the packages.

Generating an R expression from the DESCRIPTION file is of course completely possible and something I want to do to support packages that aren't indexed by CRAN/BioC (like your private package, and other packages hosted on github). I'm happy to work with others on a solution if there's broader interest in this.
