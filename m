From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Sun, 06 Aug 2023 22:02:51 +0000
Message-ID: <247490.c1666977860@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1666977860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also we need to make sure that we aren't breaking "blessed precompiled" vendor toolchains like `gcc-arm-embedded` -- we can't change their choice of triple.

This PR needs to be considered very carefully.  Please don't rush forward with this.
