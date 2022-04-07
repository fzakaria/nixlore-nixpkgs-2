From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: 0.8.2 -> 1.0.1
Date: Thu, 07 Apr 2022 11:10:05 +0000
Message-ID: <167596.rc845008868@nixpkgs.nixlore.dev>
In-Reply-To: <167596.patch.9982187ea4e5@nixpkgs.nixlore.dev>
References: <167596@nixpkgs.nixlore.dev> <167596.patch.9982187ea4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167596#discussion_r845008868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -70,6 +70,11 @@ mkDerivation {
> [...]
>    ];
>  
> +  qmakeFlags = [
> +    "DEFINES+=DISABLE_APPLICATION_UPDATES"
> +    "CONFIG+=qtquickcompiler"
> +  ];
> +
>    preBuild = ''

```suggestion
  postPatch = ''
```
