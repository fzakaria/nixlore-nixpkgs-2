From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Thu, 11 Feb 2021 12:29:43 +0000
Message-ID: <112764.r588507542@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#pullrequestreview-588507542
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

General comments on the up- and downsides of this change:

https://github.com/NixOS/nixpkgs/issues/112763#issuecomment-777417991

More specifically to this PR: this PR should also update the `cargoSha256` of every existing derivation that uses `buildRustPackage`, right?
