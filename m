From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 13:09:30 +0000
Message-ID: <112764.c777444238@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-777444238
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> General comments on the up- and downsides of this change:
> 
> [#112763 (comment)](https://github.com/NixOS/nixpkgs/issues/112763#issuecomment-777417991)
> 
> More specifically to this PR: this PR should also update the `cargoSha256` of every existing derivation that uses `buildRustPackage`, right?

Out-of-tree users might get also unhappy because their packages break and checksums are incompatible between unstable and stable, so we need to do this carefully.
