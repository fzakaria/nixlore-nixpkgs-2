From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 11 Jan 2023 23:45:29 +0000
Message-ID: <209870.c1379625677@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1379625677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current ofborg failure is due to `dejagnu`, which is a dependency of `nix` and therefore part of the IFD for`ofborg-eval-lib-tests`.

I'm working on the [fix described here](https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379622862)
