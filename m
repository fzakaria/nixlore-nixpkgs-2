From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Mon, 28 Dec 2020 03:08:14 +0000
Message-ID: <101628.c751558359@nixpkgs.nixlore.dev>
In-Reply-To: <101628@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#issuecomment-751558359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- code-server

`patchPhase` should not be overridden, use `postPatch` instead.
