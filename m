From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation.man.mandb: Add skipPackages option, and include nixos-version
Date: Fri, 13 Jan 2023 13:41:32 +0000
Message-ID: <209939.c1381864768@nixpkgs.nixlore.dev>
In-Reply-To: <209939@nixpkgs.nixlore.dev>
References: <209939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209939#issuecomment-1381864768
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you *could* have 2 stages of system path creation, the first stage would contain almost all packages, including the nixos-version man pages, and the man cache would be built from that, then the second stage would incorporate the nixos-version binary...

That complexity is probably worse than the impurity of this approach, though.
