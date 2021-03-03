From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Wed, 03 Mar 2021 19:34:42 +0000
Message-ID: <114065.c790000495@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-790000495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stigtsp @SuperSandro2000 would a `perlPreHook = lib.optionalString stdenv.isDarwin "export LD=$CC"` also work for `perlPackages.PerlIOLayers`? I realise the `-mmacosx-version-min=10.12` is meant for the compiler, not linker.

Can we set it for both Linux and Darwin? Not sure how perlPackages works but I could try to build it.
