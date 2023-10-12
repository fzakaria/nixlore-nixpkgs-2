From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.{jaxtyping,equinox}: update
Date: Thu, 12 Oct 2023 20:38:20 +0000
Message-ID: <260532.c1760333242@nixpkgs.nixlore.dev>
In-Reply-To: <260532@nixpkgs.nixlore.dev>
References: <260532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260532#issuecomment-1760333242
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff LGTM

Unfortunately, the tests of `jaxtyping fail because of a collision between two "variation" of the `jaxtyping` derivation ending in the python environment.
I don't get why it starts to pause a problem now...
