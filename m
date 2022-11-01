From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry2nix: regression due to change in nixpkgs Python packaging
Date: Tue, 01 Nov 2022 16:23:54 +0000
Message-ID: <198137.c1298787917@nixpkgs.nixlore.dev>
In-Reply-To: <198137@nixpkgs.nixlore.dev>
References: <198137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198137#issuecomment-1298787917
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it's still `removePathDependenciesHook`

Nix-alien hasn't updated the pinned version of the poetry2nix flake input yet to include the fix, so I had to put poetry2nix in my flake as an input and set `nix-alien.inputs.poetry2nix.follows = "poetry2nix";`

Have you tried it with that?
