From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Mon, 11 Apr 2022 01:27:14 +0000
Message-ID: <168113.c1094450962@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094450962
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't quite understand? This PR changes the predicate _from_ `isPower` _to_ `isPower32BigEndian`. (maybe this was a result of the confusion I caused with my error above).

`isPower`, not `isPowerPC`. On `master` it's `isPowerPC` atm (aka `isPower32BigEndian`), but it really should be `isPower` since GHC has NCG support for all (?) power pc platforms.
