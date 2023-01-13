From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation.man.mandb: Add skipPackages option, and include nixos-version
Date: Fri, 13 Jan 2023 16:20:28 +0000
Message-ID: <209939.c1382078838@nixpkgs.nixlore.dev>
In-Reply-To: <209939@nixpkgs.nixlore.dev>
References: <209939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209939#issuecomment-1382078838
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I had missed until now that the nixos-version manpage wasn't part of the nixos-version package in the first place.

So no modification was necessary. That's your patch unmodified.

Anyway, this version doesn't avoiding updating as many things as the other method, but it does sidestep the man cache generation, which was the big time waster.
