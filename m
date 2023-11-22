From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitmsgfmt: init at 1.6.0
Date: Wed, 22 Nov 2023 18:13:46 +0000
Message-ID: <249865.c1823254265@nixpkgs.nixlore.dev>
In-Reply-To: <249865@nixpkgs.nixlore.dev>
References: <249865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249865#issuecomment-1823254265
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onemoresuza thanks for the review. Fixed the `cargoHash` -> `cargoSha256` and moved to pkgs/by-name. I had done that already while doing the 1.5.0 -> 1.6.0 update but noticed the README say

> Only packages defined using `pkgs.callPackage`.

in https://github.com/NixOS/nixpkgs/tree/d35a953/pkgs/by-name#limitations so kept in the category hierarchy, glad to be able to put it into by-name instead. I rebuilt with --check and had a successful build :+1:.
