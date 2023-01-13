From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tidalapi: init at 0.7.0
Date: Fri, 13 Jan 2023 19:04:37 +0000
Message-ID: <210219.rc1069891248@nixpkgs.nixlore.dev>
In-Reply-To: <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
References: <210219@nixpkgs.nixlore.dev> <210219.patch.9f5fc1ba37ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210219#discussion_r1069891248
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "tidalapi";
> +  version = "0.7.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-LdlTBkCOb7tXiupsNJ5lbk38syKXeADvi2IdGpW/dk8=";

```suggestion
    hash = "sha256-LdlTBkCOb7tXiupsNJ5lbk38syKXeADvi2IdGpW/dk8=";
```

We prefer the more recent hash attribute.
