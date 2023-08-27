From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] harsh: init at 0.8.28
Date: Sun, 27 Aug 2023 00:33:56 +0000
Message-ID: <251678.c1694532264@nixpkgs.nixlore.dev>
In-Reply-To: <251678@nixpkgs.nixlore.dev>
References: <251678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251678#issuecomment-1694532264
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's already building from source, but it's a bit weird to use `fetchurl` when we have things like `fetchFromGitHub`. Maybe you could use [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/go-dork/default.nix) for reference?

`buildPhase` and `installPhase` is mostly automatically determined by the project files in the source.
