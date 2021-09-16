From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 22:56:30 +0000
Message-ID: <138186.c921317495@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921317495
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that's a good idea. Is there any way we can actually set the `nixpkgs` input in a flake (since we'd make a trivial flake in the test) to the current Nixpkgs tree being tested, though? I can't think of a trivial way to do this...

Can you use `path` inputs with relative paths? `nixpkgs.url = "path:../../.";` for example?

I know they work with absolute paths like `nixpkgs.url = "path:/home/foobar/nixpkgs";`

EDIT: https://github.com/NixOS/nix/issues/3978
