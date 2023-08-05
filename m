From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Sat, 05 Aug 2023 13:52:06 +0000
Message-ID: <247035.c1666511987@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#issuecomment-1666511987
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with documenting this, but the usual way to package cargo packages with make files (or meson) is to use `stdenv.mkDerivation` and use the hooks directly
