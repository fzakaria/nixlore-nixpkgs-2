From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Fri, 06 Aug 2021 02:44:44 +0000
Message-ID: <108248.c893961057@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-893961057
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann If I remember correctly, we were thinking that this error was originally caused by `cabal2nix` not correctly showing errors.  For instance, not being able to find a `.cabal` file.

I think recently we got a PR to cabal2nix that made it show more errors (instead of falling back to looking for `nix-prefetch-url`).

This can probably be closed?
