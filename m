From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Thu, 07 Oct 2021 21:29:22 +0000
Message-ID: <140889.rc724547108@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r724547108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/python-modules/sage-setup.nix b/pkgs/applications/science/math/sage/python-modules/sage-setup.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage
> +, sage-src
> +, pkgconfig # the python module, not the pkg-config alias

```suggestion
, pkgconfig
```

aliases are not allowed anyway and this is well known.
