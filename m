From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make Quarto available on all platforms
Date: Fri, 29 Sep 2023 15:11:10 +0000
Message-ID: <258043.c1741047521@nixpkgs.nixlore.dev>
In-Reply-To: <258043@nixpkgs.nixlore.dev>
References: <258043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258043#issuecomment-1741047521
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1725063775, I saw that [here](https://github.com/b-rodrigues/nixpkgs/blob/1a5bf733d96e5ea458aee52dc487b7350115d5aa/pkgs/development/libraries/quarto/default.nix#L20-L35) that `src` and `sourceRoot` is set depending on the host system (it downloads the linux source for linux, and the darwin source for darwin). I think this is missing from your PR?

If this is the case, I think we can keep the `platforms` field, but add the `x86_64-darwin` system inside it.

If possible, I'd like the formatting changes to be in a separate commit, but only for the indentation part (`[ ]` instead of `[]` is actually more common in nixpkgs).

We have an amazing [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) file, which tells you the commit message conventions (section [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)).

Be careful mentioning people in PR and committing, I received an email for each commit afterwards.
