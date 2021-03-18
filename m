From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: update llvm on darwin to current
Date: Thu, 18 Mar 2021 20:48:59 +0000
Message-ID: <116700.c802287122@nixpkgs.nixlore.dev>
In-Reply-To: <116700@nixpkgs.nixlore.dev>
References: <116700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116700#issuecomment-802287122
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kloenk `x86_64-darwin` defaults LLVM (and by extension `stdenv`) to LLVM 7:

* https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L10687-L10697

I don't know why it hasn't been updated since, but it's a separate (and probably a bigger) issue from just Rust.

@thefloweringash it doesn't seem to happen to me on either `aarch64-darwin` or `x86_64-darwin` (`master` branch there). How can I replicate this?
