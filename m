From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Many improvements to haskell.packages.ghcHEAD
Date: Wed, 17 Nov 2021 13:33:51 +0000
Message-ID: <146381.c971587783@nixpkgs.nixlore.dev>
In-Reply-To: <146381@nixpkgs.nixlore.dev>
References: <146381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146381#issuecomment-971587783
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the one hand, this looks really cool. On the other hand, it looks like a lot of additional complexity. It’s another script that could fail for some reason when trying to quickly do an update, etc.

Very understandable. I wouldn't suggest for a moment that any ghcHEAD stuff became a blocker for merging.

I was a bit unsure whether to add it to the update script and instructions, but opted to to make sure that this script doesn't regress.

I'm happy to consider other ways of making sure this doesn't regress outside of putting it in the regular updates.
