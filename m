From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Wed, 18 Oct 2023 04:59:46 +0000
Message-ID: <252913.c1767644422@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#issuecomment-1767644422
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious what the status on this is, let me know if there's anyway I can help! Is it possible we can add an option for the electron gui app to this package or should we add it in a new separate package?

I'm not a package maintainer, however I'll mention that before Nix had Chia, I wrote a derivation for personal use. The GUI is both more difficult to package and maintain, as well as having more dependencies many people would not want to pull in (e.g. if they are running Chia on a server, raspberry  pi, headless nodes in general.)  (*cough* electron)  It would be great to have the GUI in nixpkgs. I would say definitely a seperate package.


I'd love to help with Chia too, I've been a Chia supporter since the mainnet launch day. I don't currently know any of the best practices or style rules for nixpkgs, and couldn't currently commit to being a maintainer even if I was more familiar though.


btw it appears trivial to tweak this merge to be 2.1.2 instead of 2.0.1
