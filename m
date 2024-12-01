From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: OpenAL fails to initialize, no audio in-game
Date: Sun, 01 Dec 2024 11:02:57 +0000
Message-ID: <206378.c2509694119@nixpkgs.nixlore.dev>
In-Reply-To: <206378@nixpkgs.nixlore.dev>
References: <206378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206378#issuecomment-2509694119
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend you create shells for each of your projects, or alternatively create shells for each kind of project. The big advantage of Nix is that you don't need to have all your development dependencies installed globally. Many people create a Nix Flake in every project that is tailored to the specific use case. That way, you have a portable and reproducible development environment.

You can also integrate these devShells into your usual shell/IDE using https://github.com/nix-community/nix-direnv.
