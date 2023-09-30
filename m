From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Sat, 30 Sep 2023 13:57:54 +0000
Message-ID: <254741.c1741772444@nixpkgs.nixlore.dev>
In-Reply-To: <254741@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#issuecomment-1741772444
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pennae the consensus is that it should be prominent, so not an appendix. If I made it an inline content of [Using Nixpkgs](https://nixos.org/manual/nixpkgs/stable/#part-using), could I give it an anchor?

you can, but that would mean dropping the heading. if immediate prominence is the goal then sure, make it a chapter so it'll stand out—there's no reason we can't revise the structure later if a better place becomes evident. (personally we'd add that chapter at the end of the part and, as time comes, put porting/cross-compiling/etc information there)
