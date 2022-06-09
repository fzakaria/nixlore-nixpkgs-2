From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 09:07:01 +0000
Message-ID: <176998.c1150866836@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150866836
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that `haskell.packages.ghc8107.purescript` produces a working `purs` binary, maybe it has some disadvantage that I’m not aware of.

But on the other hand, this also means we get the purs library as @cdepillabout noted above. So I’m in favor of leaving things as they are for now; alternatively replacing the toplevel `purescript` with a statically built version of the ghc8107 one, but see https://github.com/justinwoo/my-blog-posts/blob/4236c827e760a0e94a0ecdad1e7160516e6659b3/posts/2019-04-29-why-easy-purescript-nix.md#this-is-the-default-in-nixpkgs-now-for-a-reason for the historical context of using a pre-built binary.
