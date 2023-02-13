From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/haskell/test-configurations.nix: support ghcHEAD
Date: Mon, 13 Feb 2023 13:37:32 +0000
Message-ID: <212635.c1427957284@nixpkgs.nixlore.dev>
In-Reply-To: <212635@nixpkgs.nixlore.dev>
References: <212635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212635#issuecomment-1427957284
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I understand what this PR is trying to do. I mean, I get that you're trying to use the GHC HEAD version (like 9.7) instead of `ghcHEAD`, but I don't understand why.

Only for the configuration file! This is so that a newly released GHC can just inherit the configuration file we already (ideally) worked on for the GHC HEAD version and start over in a new file for HEAD.

Also, this PR doesn't change anything, it just allows for `test-configurations.nix` to work with GHC HEAD at all which wasn't the case before.
