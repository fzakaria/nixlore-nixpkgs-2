From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avell-unofficial-control-center: init at 1.0.4
Date: Mon, 31 May 2021 09:41:44 +0000
Message-ID: <124234.rc642359980@nixpkgs.nixlore.dev>
In-Reply-To: <124234.patch.d5d679948567@nixpkgs.nixlore.dev>
References: <124234@nixpkgs.nixlore.dev> <124234.patch.d5d679948567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124234#discussion_r642359980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elevate/default.nix b/pkgs/development/python-modules/elevate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "53ad19fa1de301fb1de3f8768fb3a5894215716fd96a475690c4d0ff3b1de209";
> +  };
> +
> +  patches = [ (fetchpatch {
> +    # This is for not calling shell wrappers through Python, which fails.
> +    url = "https://github.com/rkitover/elevate/commit/148b2bf698203ea39c9fe5d635ecd03cd94051af.patch";
> +    sha256 = "1ky3z1jxl1g28wbwbx8qq8jgx8sa8pr8s3fdcpdhdx1blw28cv61";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
    # This is for not calling shell wrappers through Python, which fails.
    url = "https://github.com/rkitover/elevate/commit/148b2bf698203ea39c9fe5d635ecd03cd94051af.patch";
    sha256 = "1ky3z1jxl1g28wbwbx8qq8jgx8sa8pr8s3fdcpdhdx1blw28cv61";
    })
  ];
```
