From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Sun, 14 May 2023 11:16:09 +0000
Message-ID: <120472.rc1193126372@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r1193126372
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, midiutil
> +, numpy
> +, pytestCheckHook
> +, scikitimage
> +, scikit-learn
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonPackage {
```

No recursion required here.
