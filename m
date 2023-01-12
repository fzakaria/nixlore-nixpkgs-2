From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poetry: don't use poetry2nix
Date: Thu, 12 Jan 2023 01:12:40 +0000
Message-ID: <209534.c1379683880@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534#issuecomment-1379683880
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this begs the question: What is even the purpose of having maintainers listed if you're going to continuously go against their wishes anyway? I've been clearly saying no to efforts like this in the past and @dotlambda is well aware of this.
But if you're going to keep steamrolling despite maintainer wishes I'm not gong to keep fighting this.
I'm sick and tired of this crap and quite frankly on a personal level it's extremely demotivating.

IMHO this is the exact opposite direction to what nixpkgs should go towards as I see the current Python maintenance model in nixpkgs as unsustainable, and for the lack of a better word to express it, insane.

Additionally, as I have express before this results in leaking all of the dependencies of poetry via `$PYTHONPATH`, making this package extremely broken in a nix-shell environment.
You would need to adopt a similar "vendoring" as the existing poetry package does not to have spectacularly broken imports.
