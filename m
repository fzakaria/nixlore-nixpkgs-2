From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Sat, 15 May 2021 18:21:25 +0000
Message-ID: <122633.c841704319@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-841704319
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl Sorry it took a while. I tried building the app with this and could not make it work. I am actually not sure what I am doing wrong here.

I've distilled the problem into a standalone repo at https://github.com/gleber/buildRebar3-test-app which pins Nixpkgs to https://github.com/dlesl/nixpkgs/tree/rebar3-bare-compile2 using Niv.

Please take a look what happens when you do:

    git clone https://github.com/gleber/buildRebar3-test-app.git
    cd buildRebar3-test-app
    nix-build
