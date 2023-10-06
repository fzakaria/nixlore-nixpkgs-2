From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pythonImportsCheckHook: restrict to propagated build inputs
Date: Fri, 06 Oct 2023 13:15:56 +0000
Message-ID: <257527.c1750665983@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527#issuecomment-1750665983
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @mweinelt @jonringer @tjni sorry for the ping, i'd like to get this in before the ZHF feature freeze in 10 days.

I've now built all packages that grep for `"pythonImportsCheck"`, made a touchup change to the import hook, and rebased onto `staging...master`. I don't have merge conflicts with master, only staging. 

Should we

1. strip the `FIXME`s, rebase on top of staging, merge this into staging, then deal with any packages i might have missed there,
2. or do a design change (see [comment](https://github.com/NixOS/nixpkgs/pull/257527#issuecomment-1743147830)) and maybe setup a hydra job for this PR?

btw, i'll be afk until Monday, but will answer here by mobile
