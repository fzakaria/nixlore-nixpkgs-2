From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 04:34:17 +0000
Message-ID: <245826.c1654988565@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1654988565
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair. I guess xcbuild has bitrotted enough that it's not good enough to build some contemporary things? (Did it never implement the new build system Xcode added a while ago? Maybe llbuild being open source would help there, though of course that's a bit of a "just write a whole thing" kind of idea.)

Another thing to consider if we want to build substantial Mac GUI apps in Nix is that we also need a story that makes sense for code signing and entitlements, which is another can of worms with potential security model implications :(
