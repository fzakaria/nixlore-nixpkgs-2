From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 19:25:06 +0000
Message-ID: <206915.c1363265571@nixpkgs.nixlore.dev>
In-Reply-To: <206915@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#issuecomment-1363265571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this will be an exact hash equivalent of the derivation which nix develop creates directly in C++ code.

Why do you need the exact same drv hash? I don't see why it's useful because `nix develop` doesn't build its derivation.
