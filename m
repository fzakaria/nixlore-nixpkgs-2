From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Wed, 03 Jun 2020 17:17:57 +0000
Message-ID: <89425.c638336574@nixpkgs.nixlore.dev>
In-Reply-To: <89425@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#issuecomment-638336574
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. I had some branch somewhere tweaking `release-lib` so I think cross platforms and native platforms would looks more disimilar (I don't really like using `pkgCross`, `pkgStatic`, etc. in production), but we can worry about that later.
