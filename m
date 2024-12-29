From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Sun, 29 Dec 2024 18:06:05 +0000
Message-ID: <147448.c2564801498@nixpkgs.nixlore.dev>
In-Reply-To: <147448@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#issuecomment-2564801498
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do like tightening the requirements for how Bash is written in the stdenv, so I'm amenable to something in this direction, [...]
> 
> What do others think?

I opened #353490 a while ago. Still a draft, but that's the direction I'd like to go. We can discuss the details of what exactly to do (which linting rules to enable/disable etc.) once we have at least some basic CI support available. Without CI all efforts to fix up bash code are wasted, because consistency will be impossible.
