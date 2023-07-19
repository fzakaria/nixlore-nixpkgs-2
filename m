From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.hatchling: 1.13.0 -> 1.18.0
Date: Wed, 19 Jul 2023 14:56:21 +0000
Message-ID: <243812.rc1268201310@nixpkgs.nixlore.dev>
In-Reply-To: <243812.r1537301364@nixpkgs.nixlore.dev>
References: <243812@nixpkgs.nixlore.dev> <243812.r1537301364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243812#discussion_r1268201310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trove-classifiers/build-without-calver.patch b/pkgs/development/python-modules/trove-classifiers/build-without-calver.patch
> @@ -0,0 +1,30 @@
> [...]
> +index 826eac7..ade0ce8 100644
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -12,6 +12,7 @@ with open(path.join(here, "README.md"), encoding="utf-8") as f:
> + setup(
> +     name="trove-classifiers",
> +     description="Canonical source for classifiers on PyPI (pypi.org).",
> ++    version="VERSION",

```suggestion
+    version="@version@",
```
