From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Fri, 05 Nov 2021 06:22:48 +0000
Message-ID: <142940.c961654562@nixpkgs.nixlore.dev>
In-Reply-To: <142940@nixpkgs.nixlore.dev>
References: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940#issuecomment-961654562
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think my main suggestion would be to split this into at least two pull requests:

Done: https://github.com/NixOS/nixpkgs/pull/144705

> This will make the nesting problem cause of the flipped arguments less problematic. 

Was this referring to the use of `lib.pipe` to make using the current functions nicer, or the fact that this change itself solves the nasty nesting problem? I agree with both, but the neatest solution overall IMO is `lib.pipe` with these flipped functions.
