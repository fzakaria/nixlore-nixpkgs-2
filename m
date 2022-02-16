From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 10:25:02 +0000
Message-ID: <160067.rc807769620@nixpkgs.nixlore.dev>
In-Reply-To: <160067.patch.3411fecdd5af@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev> <160067.patch.3411fecdd5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#discussion_r807769620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace pytest.ini \
>        --replace "--metadata PACKAGE_UNDER_TEST parse_type" "" \
> -      --replace "--metadata PACKAGE_VERSION 0.5.6" "" \
> +      --replace "--metadata PACKAGE_VERSION 0.6.0" "" \

```suggestion
      --replace "--metadata PACKAGE_VERSION ${version}" "" \
```
