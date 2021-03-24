From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 24 Mar 2021 08:00:04 +0000
Message-ID: <105026.c805589206@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-805589206
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the missing pieces before we can merge this and have a mostly working `aarch64-dariwin` out of the box?

The plan I had was to add a working cross-compilation platform and a bootstrap tools job and send this branch to staging with everything except the aarch64-darwin bootstrap tools reference in stdenv. Then once hydra has built the bootstrap tools, plug in the trusted url/hashes. I'd like to at least get #110914, #111487 and #111988 merged separately to minimize the potential damage from this branch.
