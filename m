From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:15:18 +0000
Message-ID: <207420.rc1056715139@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.e7b618f61fb1@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.e7b618f61fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markuppy/default.nix b/pkgs/development/python-modules/markuppy/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    pname = "MarkupPy";
> +    inherit version;
> +    sha256 = "sha256-Gt7iwKVCrzeP6EVI/29rAWjzy39Ca0aWEDiivPqtDV8=";
> +  };
> +
> +  meta = with lib; {
> +    description = "An HTML/XML generator";
> +    homepage = "https://pypi.org/project/MarkupPy/";

```suggestion
    homepage = "https://github.com/tylerbakke/MarkupPy";
```
