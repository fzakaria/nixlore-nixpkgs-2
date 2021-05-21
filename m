From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Fri, 21 May 2021 19:49:27 +0000
Message-ID: <116275.c846214209@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-846214209
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the chicken-and-egg issue? You could have a local `default.nix` that takes `newScope` from the outer scope of `pkgs`, imports `pop.nix`, then constructs a new `callPackage` that has `pop` and calls `gerbil-stable.nix` etc. using it. And probably exposes `pop` somewhere…
