From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: 0.21.0 -> 0.35.2
Date: Thu, 21 Apr 2022 07:17:52 +0000
Message-ID: <166965.c1104806061@nixpkgs.nixlore.dev>
In-Reply-To: <166965@nixpkgs.nixlore.dev>
References: <166965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166965#issuecomment-1104806061
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmtime 0.36.0 was released. I opened https://github.com/NixOS/nixpkgs/pull/169544.

It builds and links in darwin under aarch64, but fails to link under x86_64 (when running with rosetta).

We can follow up over there.
