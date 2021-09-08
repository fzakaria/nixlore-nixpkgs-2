From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.121 -> 1.5.122
Date: Wed, 08 Sep 2021 01:00:42 +0000
Message-ID: <136856.r748539578@nixpkgs.nixlore.dev>
In-Reply-To: <136856@nixpkgs.nixlore.dev>
References: <136856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136856#pullrequestreview-748539578
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/balena-io/etcher/compare/v1.5.121...v1.5.122 this is small diff, looks good.

Changes:

> * Restore image file selection LED-drive pathing [Lorenzo Alberto Maria Ambrosi]
> * Update scripts submodule [Lorenzo Alberto Maria Ambrosi]
> * Change LEDs colours [Lorenzo Alberto Maria Ambrosi]
> * Windows images now show the proper warning again [Lorenzo Alberto Maria Ambrosi]
> * Fix Update and install with DNF instructions [Mohamed Salah]
> * Add possibile authorization as a query param [JSReds]
> * update the windows part [Xtraim]
> * Update SUPPORT.md [thambu1710]
> * replace make webpack with npm run webpack [Seth Falco]
> * Add loader on image select [JSReds]
> * add pnp-webpack-plugin [Zane Hitchcox]
> * Remove redundant codespell dependency/tests [Lorenzo Alberto Maria Ambrosi]

Builds, tested basic functionality, works for me.

![](https://user-images.githubusercontent.com/20080233/132428816-0929a2a7-b468-46b6-8ea2-76515d367a8a.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
