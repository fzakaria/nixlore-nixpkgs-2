From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Thu, 21 Apr 2022 08:18:51 +0000
Message-ID: <169332.c1104857143@nixpkgs.nixlore.dev>
In-Reply-To: <169332@nixpkgs.nixlore.dev>
References: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1104857143
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samhh Ah, sorry, by "exactly when this stopped working", I mean "what commit caused this to stop working".  My guess is that there is a single commit between 21.11 and current `master` you can point to and say, "this commit is when     `haskell.compiler.ghc8107` stopped working for me".

It can often take a lot of time / effort to `git bisect` in Nixpkgs, so if you're willing to do this and can find the single commit that caused this regression, it can often really help with the maintainers figuring out what the problem is.
