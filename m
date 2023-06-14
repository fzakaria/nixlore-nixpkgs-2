From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: mark broken for MIPS64 with unspecified ABI
Date: Wed, 14 Jun 2023 16:37:00 +0000
Message-ID: <237780.c1591622237@nixpkgs.nixlore.dev>
In-Reply-To: <237780@nixpkgs.nixlore.dev>
References: <237780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237780#issuecomment-1591622237
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know by chance if it was explicitly fixed in newer gcc versions?

My worry is that `nixpkgs` might not build correctly gcc versions different from the default attribute (and thus update to `gcc-13` might expose the same failure).

While at it: which attribute do you build (if we have one in `nixpkgs`)? Looking at `lib/examples` all `mips64*` ones have `gnuabi*` suffix.
