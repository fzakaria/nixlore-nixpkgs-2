From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helix: unable to fetch / build custom tree-sitter grammars
Date: Sun, 16 Apr 2023 17:13:54 +0000
Message-ID: <223732.c1510435110@nixpkgs.nixlore.dev>
In-Reply-To: <223732@nixpkgs.nixlore.dev>
References: <223732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223732#issuecomment-1510435110
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `hx --grammar fetch` and `hx --grammar build` now seem to work. I still couldn't get that custom grammar I'm testing with to work, but there's now a bunch of `.so` files in `~/.config/helix/runtime/grammars` - so I guess it'd work in theory, and might very well be a problem with that specific grammar.

Let's close this one.
