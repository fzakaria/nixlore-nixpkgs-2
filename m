From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Fri, 26 Apr 2024 10:46:37 +0000
Message-ID: <245519.c2079145137@nixpkgs.nixlore.dev>
In-Reply-To: <245519@nixpkgs.nixlore.dev>
References: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519#issuecomment-2079145137
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brumik You didn't include the error message so I can only guess, but you probably need to add libnvjitlink to buildInputs of a specific dependency using poetry2nix's "overrides" (e.g. I see the commit quoted above, 7c103f4, uses mkPoetryEnv with the "overrides" argument - that's probably it, although I"m by no means proficient with poetry2nix).

However, let's please proceed with this conversation on discourse.nixos.org or in https://matrix.to/#/%23users%3Anixos.org. The original issue wasn't about poetry2nix
