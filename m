From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: init at 2.0
Date: Tue, 13 Oct 2020 13:57:17 +0000
Message-ID: <99572.r507464604@nixpkgs.nixlore.dev>
In-Reply-To: <99572@nixpkgs.nixlore.dev>
References: <99572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99572#pullrequestreview-507464604
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on Ubuntu 18.04, binary builds & launches, though I can't test beyond the ROM selection dialogue. Don't think I have the permissions to kick off a `x86_64-darwin` build on ofborg (and they recently seem to get stuck anyway?) so that unfortunately goes untested.

> I don't think the libraries are used in any other projects ATM, if they were in the future, should I make separate derivations for the libraries?

I think it'd make sense to do it now, to avoiding accidental repackages later on or if a user needs only those libraries locally. IMO as it is seems acceptable to me too since they're fairly specific to the application, so I'll leave it up to you. LGTM

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
