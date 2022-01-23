From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package python3Packages.pygeos
Date: Sun, 23 Jan 2022 13:52:03 +0000
Message-ID: <156221.rc790279652@nixpkgs.nixlore.dev>
In-Reply-To: <156221.patch.e925610ca324@nixpkgs.nixlore.dev>
References: <156221@nixpkgs.nixlore.dev> <156221.patch.e925610ca324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156221#discussion_r790279652
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pygeos" ];
> +
> +  meta = with lib; {
> +    description = "Wraps GEOS geometry functions in numpy ufuncs.";
> +    homepage = "github.com/pygeos/pygeos";

```suggestion
    homepage = "https://github.com/pygeos/pygeos";
```
