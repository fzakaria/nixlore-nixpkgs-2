From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.{jaxtyping,equinox}: update
Date: Fri, 13 Oct 2023 06:45:44 +0000
Message-ID: <260532.c1760990273@nixpkgs.nixlore.dev>
In-Reply-To: <260532@nixpkgs.nixlore.dev>
References: <260532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260532#issuecomment-1760990273
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change in the `equinox` derivation besides the version bump is the addition of `optax` in the `nativeCheckInputs`.
However, removing it (as well as the tests that depend on it) doesn't solve our duplication problem.
