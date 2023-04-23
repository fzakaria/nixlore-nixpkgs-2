From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyasn1-modules: 0.2.8 -> 0.3.0, python310Packages.pyasn1: 0.4.8 -> 0.5.0
Date: Sun, 23 Apr 2023 20:59:59 +0000
Message-ID: <227630.rc1174651526@nixpkgs.nixlore.dev>
In-Reply-To: <227630.patch.f99abaaa6c71@nixpkgs.nixlore.dev>
References: <227630@nixpkgs.nixlore.dev> <227630.patch.f99abaaa6c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227630#discussion_r1174651526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyasn1/default.nix b/pkgs/development/python-modules/pyasn1/default.nix
> @@ -1,19 +1,29 @@
> [...]
> +    "pyasn1"
> +  ];
>  
>    meta = with lib; {
>      description = "Generic ASN.1 library for Python";
> -    homepage = "https://github.com/etingof/pyasn1";
> +    homepage = "https://pyasn1.readthedocs.io";
> +    chaangelog = "https://github.com/etingof/pyasn1/blob/master/CHANGES.rst";

```suggestion
    changelog = "https://github.com/etingof/pyasn1/blob/master/CHANGES.rst";
```
