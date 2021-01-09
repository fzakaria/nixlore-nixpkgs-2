From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sat, 09 Jan 2021 19:30:15 +0000
Message-ID: <92929.c757355463@nixpkgs.nixlore.dev>
In-Reply-To: <92929@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#issuecomment-757355463
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a larger problem that should be addressed more generally ... the only problem being that I have no idea how 🤔

It is entirely conceivable that a package doesn't have an equivalent on a different platform, or is broken on another platform, has a different feature set on a different platform, etc...

I'm not sure we should assume this will even work in a cross compile/platform scenario (generally speaking).

I think further discussion is required here. Or at least I'd like to know more before we proceed because I don't know enough about cross compilation to have any solid answers.
