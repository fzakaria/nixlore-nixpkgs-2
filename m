From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Tue, 14 Sep 2021 16:36:47 +0000
Message-ID: <137442.c919320223@nixpkgs.nixlore.dev>
In-Reply-To: <137442@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#issuecomment-919320223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I moved the package to another location.

Oops, sorry.

> But I'm unable to apply the patches to that package as you did in `watson`. If I apply these I just get an error: `error: anonymous function at /home/asbachb/dev/src/nix/nixpkgs/pkgs/tools/misc/csvs-to-sqlite/default.nix:1:1 called without required argument 'buildPythonPackage'`.

The new expression's only arguments should be `lib`, `python3`, and `fetchFromGitHub`.
