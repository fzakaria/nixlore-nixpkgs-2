From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Wed, 19 Apr 2023 19:36:17 +0000
Message-ID: <227125.c1515273315@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1515273315
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this mimicking other fish plugins, but **I did not test it**.

I couldn't figure out how plugins should be tested... I run `nix-build -A fish` (but I don't think that actually tested anything) and the `nixpkgs-review ` command above (no idea what that does).

I put my info as a maintainer (should I add myself to [the maintainer list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) instead?). I don't particularly care about being a maintainer (and, given the nature of sdkman-for-fish there is very little to maintain anyways) so feel free to take this over if you wish; if you don't, I have no issues updating this from time to time, but I might end up crying for help if actual nix code needs to be written in the future.

Please instruct me on how to proceed (or suggest pointers to relevant reading material).
