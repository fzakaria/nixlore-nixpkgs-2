From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: 438 -> 441
Date: Tue, 01 Jun 2021 19:12:17 +0000
Message-ID: <125257.rc643412847@nixpkgs.nixlore.dev>
In-Reply-To: <125257.patch.03956aa12b80@nixpkgs.nixlore.dev>
References: <125257@nixpkgs.nixlore.dev> <125257.patch.03956aa12b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125257#discussion_r643412847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -3,20 +3,21 @@
>  , xz
>  , wrapQtAppsHook
>  , miniupnpc_2
> -, swftools
> +, enableSwftools ? false
> +, swftools ? null

```suggestion
, swftools
```
