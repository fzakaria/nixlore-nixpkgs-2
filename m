From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: disable tests for darwin
Date: Wed, 13 Apr 2022 21:43:48 +0000
Message-ID: <168548.c1098516334@nixpkgs.nixlore.dev>
In-Reply-To: <168548@nixpkgs.nixlore.dev>
References: <168548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168548#issuecomment-1098516334
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nixpkgs-review pr 168548` `chicken` itself builds but `chickenPackages.egg2nix` doesn't, on aarch64-darwin.

Not sure why nixpkgs-review is trying to build that, given that this pr doesn't modify it
