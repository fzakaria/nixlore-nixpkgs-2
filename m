From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Thu, 21 Oct 2021 20:10:52 +0000
Message-ID: <141794.rc734011652@nixpkgs.nixlore.dev>
In-Reply-To: <141794.patch.71954f4bb0d4@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.patch.71954f4bb0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734011652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -43,13 +19,33 @@
> [...]
> +      wcwidth
> +      setuptools
> +    ];
>  
>      dontWrapQtApps = true;
>  
> +    checkInputs = [
> +      pytest

```suggestion
      pytestCheckHook
```
