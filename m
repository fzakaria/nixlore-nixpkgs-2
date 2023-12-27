From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Wed, 27 Dec 2023 04:24:33 +0000
Message-ID: <254801.c1869935427@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1869935427
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While fixing some things I've made some changes that will require a mass rebuild, including to `makeBinaryWrapper`. I also changed `lib.systems.elaborate` to use clang for FreeBSD but AFAICT that shouldn't change anything on other systems.

Let's hope ofborg doesn't have compile time limits. It looks like ruby uses makeBinaryWrapper itself, in addition to any transitive uses.
@GrahamcOfBorg build ruby_3_2
