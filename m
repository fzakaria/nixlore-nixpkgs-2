From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-{lib-}src: deprecate phases
Date: Wed, 23 Feb 2022 23:39:30 +0000
Message-ID: <161533.c1049335162@nixpkgs.nixlore.dev>
In-Reply-To: <161533@nixpkgs.nixlore.dev>
References: <161533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161533#issuecomment-1049335162
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either:
- use `stdenv` and disable the phases that are newly enabled.
- use `runCommand` and manually unpack the source.
