From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Mon, 22 Nov 2021 14:55:39 +0000
Message-ID: <142626.c975610352@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-975610352
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I initially tried injecting the `-U` command line option, but things were still not loading right or not loading everything (I mostly use downstream applications that use SuperCollider so I'm not really a SuperCollider expert). I just supplied a patch allowing pulling the system directories from environment variables at runtime instead of requiring they be hard-coded into the executable to make it load like it would on other operating systems if sc3-plugins were installed

What I linked was intended to be a pull request but you uploaded yours before I finally got back to fixing up my changes and making them good enough for a pull request. I had tests I was using in the package in https://github.com/lilyinstarlight/foosteros that I ported over yesterday which confirm that at least `MdaPiano` loads from the supercollider-with-plugins derivation

If you are good with it and have no further input on my changes that add sc3-plugins, I'm happy to make a new PR for them!
