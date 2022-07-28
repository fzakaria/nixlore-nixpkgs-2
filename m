From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: use a cross-file instead of substituteInPlace
Date: Thu, 28 Jul 2022 09:26:58 +0000
Message-ID: <183191.c1197894257@nixpkgs.nixlore.dev>
In-Reply-To: <183191@nixpkgs.nixlore.dev>
References: <183191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183191#issuecomment-1197894257
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did mean all packages using meson, and for whatever reason, we are now setting a `cross-file` for meson in `pkgs/stdenv/generic/make-derivation.nix`.
