From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Wed, 31 Aug 2022 15:47:24 +0000
Message-ID: <189113.c1233115067@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#issuecomment-1233115067
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae That doesn't solve anything. If you run `nix shell nixpkgs#foo` from a live CD, it will grab the latest nixpkgs master, unless this PR is merged. What you're talking about only takes effect **after** the generation you're suggesting, is activated.
