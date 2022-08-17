From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nbclassic: fix build failure due to nodejs deps
Date: Wed, 17 Aug 2022 13:43:50 +0000
Message-ID: <186703.rc947952708@nixpkgs.nixlore.dev>
In-Reply-To: <186703.patch.7557be5546c8@nixpkgs.nixlore.dev>
References: <186703@nixpkgs.nixlore.dev> <186703.patch.7557be5546c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186703#discussion_r947952708
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook-shim/default.nix b/pkgs/development/python-modules/notebook-shim/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +    pytest-tornasync
> +  ];
> +
> +  pythonImportsCheck = [ "notebook_shim" ];
> +
> +  meta = with lib; {
> +    description = "Switch frontends to Jupyter Server.";

```suggestion
    description = "Switch frontends to Jupyter Server";
```
