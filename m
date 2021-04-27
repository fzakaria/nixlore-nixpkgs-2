From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.poppler-qt5: 0.24.2 -> 21.1.0
Date: Tue, 27 Apr 2021 10:34:36 +0000
Message-ID: <120798.rc621083040@nixpkgs.nixlore.dev>
In-Reply-To: <120798.patch.24e6fbf4416d@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev> <120798.patch.24e6fbf4416d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798#discussion_r621083040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poppler-qt5/default.nix b/pkgs/development/python-modules/poppler-qt5/default.nix
> @@ -1,44 +1,87 @@
> [...]
> -      src = ./poppler-include-dir.patch;
> -      poppler_include_dir = "${poppler.dev}/include/poppler";
> -    })
> +    # Fix for https://github.com/frescobaldi/python-poppler-qt5/issues/43
>      (fetchpatch {
> -      url = "https://github.com/wbsoft/python-poppler-qt5/commit/faf4d1308f89560b0d849671226e3080dfc72e79.patch";
> -      sha256 = "18krhh6wzsnpxzlzv02nginb1vralla8ai24zqk10nc4mj6fkj86";
> +      url = "https://patch-diff.githubusercontent.com/raw/frescobaldi/python-poppler-qt5/pull/45.patch";

Please fetch the commit(s) instead of the PR.
