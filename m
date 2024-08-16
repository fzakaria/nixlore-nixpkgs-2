From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Fri, 16 Aug 2024 02:52:47 +0000
Message-ID: <208242.c2292636731@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2292636731
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, `version` is pretty bad. Though `with lib.maintainers` and `with lib.licenses` are still probably fine. (I don’t prefer to use them myself, but I think it’d be pointlessly antisocial to nitpick others doing so.)
> 
> Yeah, that is... not good. `nixd` would've complained a lot as mentioned in the thread (in favor of using `lib.version` though), so it's possible it could have been caught like that, but regardless this is _very not ideal..._

That diagnostic was removed in https://github.com/nix-community/nixd/pull/582. I'm currently awaiting a consensus on this issue to proceed with reimplementation.
