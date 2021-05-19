From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mercantile: init at 1.2.1
Date: Wed, 19 May 2021 06:00:25 +0000
Message-ID: <123592.rc634934865@nixpkgs.nixlore.dev>
In-Reply-To: <123592.patch.e0dbeb033494@nixpkgs.nixlore.dev>
References: <123592@nixpkgs.nixlore.dev> <123592.patch.e0dbeb033494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123592#discussion_r634934865
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mercantile/default.nix b/pkgs/development/python-modules/mercantile/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  checkInputs = [ pytestCheckHook hypothesis ];
> +
> +  meta = with lib; {
> +    description = "Spherical mercator tile and coordinate utilities";
> +    homepage = "http://mercantile.readthedocs.io/en/latest/";

```suggestion
    homepage = "https://github.com/mapbox/mercantile";
```
docs != homepage
