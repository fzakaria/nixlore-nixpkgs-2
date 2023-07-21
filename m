From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.altair: 4.2.2 -> 5.0.1
Date: Fri, 21 Jul 2023 12:01:30 +0000
Message-ID: <237915.rc1270598446@nixpkgs.nixlore.dev>
In-Reply-To: <237915.rc1269598019@nixpkgs.nixlore.dev>
References: <237915@nixpkgs.nixlore.dev> <237915.rc1269598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237915#discussion_r1270598446
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altair/default.nix b/pkgs/development/python-modules/altair/default.nix
> @@ -1,62 +1,70 @@
> [...]
> +      "tests/test_examples.py" # Disabled because it uses network
> +      "tests/vegalite/v5/test_api.py" # TODO: Disabled because of missing altair_viewer package
> +  ];
>  
>    meta = with lib; {
>      description = "A declarative statistical visualization library for Python.";
> -    homepage = "https://github.com/altair-viz/altair";
> +    homepage = "https://altair-viz.github.io";

```suggestion
    homepage = "https://altair-viz.github.io";
    downloadPage = "https://github.com/altair-viz/altair";
```
