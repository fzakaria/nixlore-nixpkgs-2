From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pixelfed: 0.11.5 -> 0.11.8
Date: Sun, 18 Jun 2023 15:30:55 +0000
Message-ID: <238307.rc1233326360@nixpkgs.nixlore.dev>
In-Reply-To: <238307.patch.806a00221597@nixpkgs.nixlore.dev>
References: <238307@nixpkgs.nixlore.dev> <238307.patch.806a00221597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238307#discussion_r1233326360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
> @@ -28,17 +28,20 @@ let
>    });
>  in package.override rec {
>    pname = "pixelfed";
> -  version = "0.11.5";
> +  version = "0.11.8";
>  
>    # GitHub distribution does not include vendored files

```suggestion
```
this does not seem to be true anymore
