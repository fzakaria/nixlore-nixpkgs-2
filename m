From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ipympl: fix build
Date: Thu, 08 Apr 2021 19:54:58 +0000
Message-ID: <118820.rc610051377@nixpkgs.nixlore.dev>
In-Reply-To: <118820.patch.94cfb8770f23@nixpkgs.nixlore.dev>
References: <118820@nixpkgs.nixlore.dev> <118820.patch.94cfb8770f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118820#discussion_r610051377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
> @@ -9,6 +9,8 @@ buildPythonPackage rec {
>      sha256 = "f0f1f356d8cb9d4fb51bb86dbbf837c190145316cb72f66081872ebc4d6db0a1";
>    };
>  
> +  buildInputs = [ jupyter-packaging ];

```suggestion
  nativeBuildInputs = [ jupyter-packaging ];
```
This is most likely only required for installing.
