From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 18:43:48 +0000
Message-ID: <104694.c732352739@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732352739
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I think you want pkg-config, not pkgconfig in nativeBuildInputs?)

Yes indeed, it's weird it was building on my machine with `nix-build . -A python3Packages.kivy` but not when used in a project :/
