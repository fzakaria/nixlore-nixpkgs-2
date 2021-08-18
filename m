From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Wed, 18 Aug 2021 14:17:34 +0000
Message-ID: <134657.c901153965@nixpkgs.nixlore.dev>
In-Reply-To: <134657@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#issuecomment-901153965
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo uses `jbuild`, an old version of `dune`. Since the change was a trivial `dune upgrade`, I figured it's best to just patch it and use `buildDunePackage` instead of figuring out how to build with `jbuild` (probably with dune 1).
