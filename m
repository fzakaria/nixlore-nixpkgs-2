From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcHEAD: get JS backend to work
Date: Sat, 18 Feb 2023 14:19:56 +0000
Message-ID: <208879.c1435687321@nixpkgs.nixlore.dev>
In-Reply-To: <208879@nixpkgs.nixlore.dev>
References: <208879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208879#issuecomment-1435687321
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata Interesting! We should find out if it is possible to build “dynamic” js objects or not with the JS backend – if not, we simply need to disable building shared objects for the js backend in `generic-builder.nix` which I may have neglected.
