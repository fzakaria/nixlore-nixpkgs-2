From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Mon, 02 Aug 2021 10:11:07 +0000
Message-ID: <108101.c890902811@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-890902811
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk Thank you for the clarification!
So the intent is to fail on a binary, it wasn't clear to me just from the function name.
Would something like isutf8 from [moreutils](https://joeyh.name/code/moreutils/) be more appropriate ?
I'm not sure it's a great idea to add another dependency, but if it make the intent clearer it might be a good idea.

also if anybody is interested, I'm trying the bash upgrade in this PR https://github.com/NixOS/nixpkgs/pull/131681
(I'm not saying it will succeed :-) but I want to try)
