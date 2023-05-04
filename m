From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hacl-star-raw: fix build
Date: Thu, 04 May 2023 14:39:39 +0000
Message-ID: <229896.c1534902382@nixpkgs.nixlore.dev>
In-Reply-To: <229896@nixpkgs.nixlore.dev>
References: <229896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229896#issuecomment-1534902382
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the `x86_64-darwin` failure, probably override `stdenv` with `darwin.apple_sdk_11_0.stdenv`?

That seems reasonable. In the bigger picture it might make sense to move all of `nixpkgs` to a newer apple sdk since the currently default one is quite old right?
