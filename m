From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 13 May 2021 20:21:52 +0000
Message-ID: <120479.rc632080606@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r659267483@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r659267483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r632080606
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mapbox-earcut/tests.patch b/pkgs/development/python-modules/mapbox-earcut/tests.patch
> @@ -0,0 +1,67 @@
> +diff --git a/tests/test_earcut.py b/tests/test_earcut.py

Same comment as above, especially since this is a repeating pattern.
```bash
substituteInPlace tests/test_earcut.py --replace \
   "pytest.raises(ValueError, message(\"Expecting ValueError\")" "with pytest.raises(ValueError)"
