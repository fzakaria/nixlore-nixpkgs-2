From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Wed, 02 Mar 2022 10:30:49 +0000
Message-ID: <152957.rc817557183@nixpkgs.nixlore.dev>
In-Reply-To: <152957.patch.b79969213215@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.patch.b79969213215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r817557183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  pythonImportsCheck = [ "opensfm" ];
> +
> +  meta = {
> +    maintainers = [ lib.maintainers.SomeoneSerge ];
> +    license = lib.licenses.bsd2;
> +    description = "Open source Structure-from-Motion pipeline from Mapillary";
> +    homepage = "https://opensfm.org/";
> +    platforms = lib.platforms.unix;

```suggestion
```
that is the default
