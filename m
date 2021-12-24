From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Fri, 24 Dec 2021 03:45:33 +0000
Message-ID: <138368.c1000635441@nixpkgs.nixlore.dev>
In-Reply-To: <138368@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#issuecomment-1000635441
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4ac0f8e045b31feac792bd39fa26e5f12dc18fe7 was intended to address [a failure borg revealed on darwin](https://logs.nix.ci/?key=nixos/nixpkgs.138368&attempt_id=734b00f5-71ec-4327-9bb1-f98c4de3b8f0) but now it won't build at all due to timeouts. I don't have a darwin machine to test on. I could just use `disallowReferences = op (!stdenv.isDarwin) baseRuby` instead?
