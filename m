From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Mon, 24 Jul 2023 11:24:35 +0000
Message-ID: <244775.c1647725642@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1647725642
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without entering the merits of the proposals, your protest would have some merit for "syntatic sugar" parts - namely, things like indentation and one-element-per-line listings. They do not change the AST (abstract syntax tree).

However, `with` is not a syntatic sugar. It was abused as syntatic sugar, but it isn't. 
So, it is far from being amenable to automation.

Indeed, I have given a NixOS-blessed reference about this issue:

https://nix.dev/recipes/best-practices#with-scopes

For completion, here is a more technical post about the hurdles of `with`:

https://www.tweag.io/blog/2023-01-24-nix-with-with-nickel/

The examples are instructive.
