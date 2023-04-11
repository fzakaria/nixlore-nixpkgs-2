From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 13:38:16 +0000
Message-ID: <225735.c1503370835@nixpkgs.nixlore.dev>
In-Reply-To: <225735@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#issuecomment-1503370835
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In camamolile 2.0.1 there is a comomile_compat lib with compatability bindings, however any libs using cam 1 would have to have their dune files patched. I don't know if it is worth having 2 packages or biting the bullet and patching every lib relying in camo 1 and bumping to camo2.

We even have `camomile_0_8_2` (and an implicit `camomile_0_8_5`) in nixpkgs, so aliasing the original one to `camomile_1_0_2` isn't so bad.
