From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Mon, 01 Feb 2021 15:03:24 +0000
Message-ID: <109393.c770921817@nixpkgs.nixlore.dev>
In-Reply-To: <109393@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#issuecomment-770921817
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse thanks for the patience on your side, too!

a short feedback about the process:

i was missing a "dev env" where i can evaluate expressions, inspect the results, adjust logging categories, and look at backtraces. it's probably my bad, that i didn't invest enough time to learn more about nix (i'm coming from an emacs + lisp background, mostly)... but i suspect that the tools and the docs are also lacking. i was mostly invoking tools from the shell to test what's happening, and it's less than ideal when trying to understand how stuff like `lib.mkDefault` works. or even to find out that i can do something like that.

i was mostly just looking for what other packages are doing and trying to mimic them. to help this, it would be nice to have a list of "exemplary" packages that are doing The Right Thing™ through and through, and that can be used for copying solutions from.

i'm skeptical that github and PRs scale well for something like this repo, but then it needs a single linear history, so... it's not that i have an alternative suggestion.

thanks for your work on Nix! moving my laptop to nixos was a surprisingly pleasant experience!
