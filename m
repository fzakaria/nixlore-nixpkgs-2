From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gcc: deduplicate version expressions
Date: Mon, 21 Aug 2023 06:29:59 +0000
Message-ID: <249707.c1685728409@nixpkgs.nixlore.dev>
In-Reply-To: <249707@nixpkgs.nixlore.dev>
References: <249707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249707#issuecomment-1685728409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `patches/default.nix` expression is more complicated than necessary because it _preserves the order of the patches exactly_. A follow-up PR will greatly simplify that file, but that follow-up PR won't preserve `drvPath`s like this one does.

Found here:

- https://github.com/NixOS/nixpkgs/pull/250496
