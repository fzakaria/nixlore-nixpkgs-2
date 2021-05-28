From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 00:31:47 +0000
Message-ID: <123287.c850029962@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#issuecomment-850029962
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First things first: Welcome to Nix Packages! 🎊🥳🥳
I will be your guide.

Next thing next: please, put everything inside `stdenv.mkDerivation rec {`. This is the "nixpkgs way" of doing the things here. Indeed it is almost impossible to review your code without rewriting it first. There are many fine points I need to point you out.
