From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:49:58 +0000
Message-ID: <191532.rc973611506@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.b0f1f710ae3e@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.b0f1f710ae3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microdata/default.nix b/pkgs/development/python-modules/microdata/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  pythonImportsCheck = [ "microdata" ];
> +
> +  meta = with lib; {
> +    description = "python library for extracting html microdata";

```suggestion
    description = "Library for extracting html microdata";
```
