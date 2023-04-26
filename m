From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Wed, 26 Apr 2023 14:32:41 +0000
Message-ID: <227914.c1523526760@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-1523526760
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.  I happen to have been working on this same project last week.

I've hastily put together a repo so you folks can view my work.  See <https://github.com/roconnor/nixpkgs-bootstrap>.  So far I've gone as far as building ~`bash-2.05b`~ `musl-1.1.24`.

I wasn't really ready to showcase this yet, so it is still unpolished and has no documentation.  My packages for tinycc and lower are not as refined as yours.  In particular, I wasn't really aware of your `builtins.placeholder` trick for bootstrapping.

Another difference is that my project is deliberately designed to be independent of nixpkgs, though with the idea that it could be integrated into nixpkgs without difficulty.
