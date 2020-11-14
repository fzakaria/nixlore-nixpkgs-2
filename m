From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: repl fails to start
Date: Sat, 14 Nov 2020 19:56:49 +0000
Message-ID: <103557.c727257620@nixpkgs.nixlore.dev>
In-Reply-To: <103557@nixpkgs.nixlore.dev>
References: <103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103557#issuecomment-727257620
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, compare the output of `idris2 --paths` in the working and non-working case:

```
idris2 --paths
+ Working Directory      :: "/home/user"
+ Source Directory       :: Nothing
+ Build Directory        :: "build"
+ Output Directory       :: "build/exec"
+ Installation Prefix    :: "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1"
+ Extra Directories      :: [".", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/base", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/contrib", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/network", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/prelude", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/prelude", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/base"]
+ CG Library Directories :: ["/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/lib", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/lib", "/home/user"]
+ Data Directories       :: ["/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/support", "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/support"]
```

This might also hint to the source of the problem.
