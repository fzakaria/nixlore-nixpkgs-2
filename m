From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Fri, 05 Nov 2021 09:51:34 +0000
Message-ID: <142940.r798681507@nixpkgs.nixlore.dev>
In-Reply-To: <142940@nixpkgs.nixlore.dev>
References: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940#pullrequestreview-798681507
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’m okay with the change in general, but I have some changes I would like to see:

* don’t deprecate the old module functions
* call it `.compose` instead of `composable` (just less typing and same content)
* Define everything in `compose` in terms of the old definitions, don’t duplicate any implementation as it does right now (single source of truth). 
* Maybe add some documentation to the non-compose module header and the nixpkgs haskell documentation that `compose` is preferred.

Other than that I’m looking forward to using these functions in the future.
