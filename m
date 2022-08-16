From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.psd-tools: Unbreak package
Date: Tue, 16 Aug 2022 09:31:21 +0000
Message-ID: <186588.rc946545310@nixpkgs.nixlore.dev>
In-Reply-To: <186588.patch.526c112e8424@nixpkgs.nixlore.dev>
References: <186588@nixpkgs.nixlore.dev> <186588.patch.526c112e8424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186588#discussion_r946545310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
> @@ -1,27 +1,46 @@
> [...]
> +
>    propagatedBuildInputs = [
> +    aggdraw
>      docopt
> +    ipython
>      pillow
> +    scikitimage
>    ] ++ lib.optionals isPy27 [ enum34 ];

```suggestion
  ];
```
