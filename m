From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Fri, 11 Jun 2021 16:46:42 +0000
Message-ID: <126593.c859710968@nixpkgs.nixlore.dev>
In-Reply-To: <126593@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#issuecomment-859710968
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsCross.raspberryPi.efont-unicode` builds fine, same with `aarch64-multiplatform`. Aren't cross-compilation issues handled by `buildInputs`, `nativeBuildInputs` and consorts?
