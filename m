From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Mon, 05 Dec 2022 16:54:12 +0000
Message-ID: <204626.rc1039846504@nixpkgs.nixlore.dev>
In-Reply-To: <204626.patch.db1a83aaa4e5@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.patch.db1a83aaa4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1039846504
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -330,21 +330,25 @@ mkYarnPackage rec {
> [...]
> 
> -## Outside of nixpkgs {#javascript-outside-nixpkgs}
> +## Outside of Nixpkgs {#javascript-outside-nixpkgs}
> 
> -There are some other options available that can't be used inside nixpkgs. Those other options are written in Nix. Importing them in nixpkgs will require moving the source code into nixpkgs. Using [Import From Derivation](https://nixos.wiki/wiki/Import_From_Derivation) is not allowed in Hydra at present. If you are packaging something outside nixpkgs, those can be considered
> +There are some other tools available, which are written in the Nix language.
> +These that can't be used inside Nixpkgs because they require [Import From Derivation](#ssec-import-from-derivation), which is not allowed in Nixpkgs.
> +Using them in Nixpkgs requires checking the intermediate build results into version control.

I don't think it's possible to use them at all unless they are copy-pasted into nixpkgs
```suggestion
```
