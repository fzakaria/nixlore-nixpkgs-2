From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Mon, 23 Aug 2021 09:47:26 +0000
Message-ID: <135345.c903612142@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903612142
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak 

@sternenseemann has mentioned to me that GHC doesn't like to be reverse bootstrapped.  So this means that you might not be able to use a new `ghc8107Binary` for bootstrapping our current `ghc8106`.  I'm not sure if this will end up making things harder for you.

Although I think @sternenseemann was saying that there may have been a patch applied that allowed some older versions of GHC to be reverse bootstrapped.

You might be well aware of this, but I wasn't when I heard it first.
