From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Mon, 13 Jun 2022 13:44:03 +0000
Message-ID: <173452.c1153933999@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#issuecomment-1153933999
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PlumpMath Thanks for your effort to add nbb to nixpkgs.
> 
> Since nbb is distributed as an npm package, I'd go with a pragmatic approach and just add the npm package to the list node packages in nix. If you are not familiar with it, here are the docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs
> 
> I tried that, and I was able to run the nbb repl.
> 
> The main issue I see with building it from source is that Clojure is not well supported in nixpkgs. There are some efforts to improve the situation, like [clj2nix](https://github.com/hlolli/clj2nix), [clojure-nix-locker](https://github.com/bevuta/clojure-nix-locker) or [clj-nix](https://github.com/jlesquembre/clj-nix) (I'm the author of the last one), but none of those are on nixpkgs yet. I'd go with the node package for now, and if in the future one of those gets into nixpkgs, we could consider trying to build nbb from the source.

A few years ago, when I was learning nixos for first time.
After learning how to install nodejs package for the first time with the link you mentioned.
Then I moved to node2nix right away.
I didn't think of that. good hint thanks.

Before going to bed this morning, I took setup of clj-nix hello, and put everything in my config nix (flake nix-darwin & nixos & wsl nixos). It's very fast and good (thanks for making clj-nix, it's fantastic @jlesquembre ).

So I'm talking about
I was thinking about you and clj-nix.

borkdude did mention you.
(I didn't know until this morning, until I asked the nbb question)

anyway like think 
Because when release bb If I wind up with as clj-nix to install bb and build nbb, Assume will the build succeed? 
that's what I thought in the morning. That's just my imagination, but for clj-nix to evolve, I plan to experiment more with clj-nix anyway.
.
Anyway, I'm going to try it by installing the nodejs nbb package as mentioned above, and if it doesn't work, I'm going to experiment with this thread from time to time.

I'm not good at English, so what you mentioned above is the current clojure error, right? @whentze (sandbox false right! Thanks)
and
Please understand even if it can be frustrating because I don't understand the words well.
If there's anything else I've missed, please reply. I'll do it right away.

good day. Thanks all.
