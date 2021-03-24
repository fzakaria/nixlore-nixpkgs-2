From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less.nix: fix escape
Date: Wed, 24 Mar 2021 22:18:02 +0000
Message-ID: <117066.c806221354@nixpkgs.nixlore.dev>
In-Reply-To: <117066@nixpkgs.nixlore.dev>
References: <117066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117066#issuecomment-806221354
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are evaluated when building the nixos manual like this for example: `nix-build nixos/release.nix -A manual`.

The current situation constitutes no eval error at least `"$${foo}"` evaluate to `$${foo}` interestingly enough, but the strings are wrong and should be fixed.
