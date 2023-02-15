From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.11] firefox-{,bin-}unwrapped: 109.0.1 -> 110.0; firefox-esr-unwrapped: 102.7.0esr -> 102.8.0esr
Date: Wed, 15 Feb 2023 13:55:03 +0000
Message-ID: <216374.c1431407140@nixpkgs.nixlore.dev>
In-Reply-To: <216374@nixpkgs.nixlore.dev>
References: <216374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216374#issuecomment-1431407140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests completed on aarch64-linux and x86_64-linux.

Copies the latest rust version from master over, including the workarounds required for aarch64-linux to use gcc11stdenv.
