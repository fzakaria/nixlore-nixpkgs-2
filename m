From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: unbreak the build by dropping a (by now) unnecessary patch
Date: Wed, 17 Feb 2021 12:22:50 +0000
Message-ID: <113396.c780520801@nixpkgs.nixlore.dev>
In-Reply-To: <113396@nixpkgs.nixlore.dev>
References: <113396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113396#issuecomment-780520801
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already fixed on `haskell-updates`: <https://github.com/NixOS/nixpkgs/commit/3868c095207a213863ef92c5beac97bf0d16e13f> Thus the fix will land in `master` on friday when the `haskellPackages` set is updated (see <https://github.com/NixOS/nixpkgs/pull/112936>). Unfortunately due to the way the `haskellPackages` set is maintained, there is up to a week of delay between a fix and it landing in `master` (which then takes time to propagates to `nixos-unstable`).

You might also find [this video explaining the fixing process for haskellPackages](https://www.youtube.com/watch?v=KLhkAEk8I20) interesting.
