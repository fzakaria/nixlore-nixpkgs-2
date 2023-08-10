From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 09:27:19 +0000
Message-ID: <248207.c1672874599@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672874599
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think a warning or comment is enough this case. This is essentially introduced compatibilities issues and potential bugs not recommend by upstream. This is the same effect as packaging clj/clojure as the same clojure binary with an optional flag, which we normally wouldn't do. Also to quote some discussion regarding this on the clojurian slack #nix channel the other day.
> 
> Again, this is already not set to default and unless someone look at the code and know what it is looking for they will not be using the `rlwrap`. And renaming the binary is surprising, it is not like upstream has a recommendation of how to name this new binary either.

I don't mean as renaming the rlwrap binary when the option enabled, I mean add an additional renamed binary for the rlwarped one when the option enabled.

Without enabling option -> bin/bb(no rlwrap)
With this option enabled -> bin/bb(no rlwrap), bin/bb-rlwrap (or whatever name it may be)
