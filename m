From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Sat, 04 Nov 2023 22:28:11 +0000
Message-ID: <233628.r1713875241@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#pullrequestreview-1713875241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need `lib.warn` backwards-compatibility placeholders on the `toFooBar` attributes; `crate2nix` uses them (in their current location).

Otherwise looks good.

Building:
- [ ] pkgs.tests.cross.sanity
