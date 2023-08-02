From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{jax,jaxlib}: update to 0.4.14
Date: Wed, 02 Aug 2023 18:38:49 +0000
Message-ID: <246712.c1662756871@nixpkgs.nixlore.dev>
In-Reply-To: <246712@nixpkgs.nixlore.dev>
References: <246712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246712#issuecomment-1662756871
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bazel deps hash fails to reproduce on aarch64-linux, also need someone to test darwin.

IIRC aarch64-linux is not a supported platform but i could be mistaken. The source builds have been broken on darwin for a minute, so we should only need to test the -bin builds, thankfully.
