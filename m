From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fast-downward: 2019-05-13 -> 19.12, build on darwin, fix runtime issues
Date: Mon, 22 Jun 2020 21:01:57 +0000
Message-ID: <90281.c647767581@nixpkgs.nixlore.dev>
In-Reply-To: <90281@nixpkgs.nixlore.dev>
References: <90281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90281#issuecomment-647767581
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually had no idea we had this in `nixpkgs`! At work we have our own derivation to build this.

I'm guessing your own derivation would put `downward` in `$out/bin`, since that's what you're calling directly from the Haskell wrapper. I believe in this one it ends up in libexec.
