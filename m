From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.10.0 -> 0.11.2
Date: Sat, 16 Apr 2022 23:03:18 +0000
Message-ID: <168394.rc851679989@nixpkgs.nixlore.dev>
In-Reply-To: <168394.patch.01be4d3e96e5@nixpkgs.nixlore.dev>
References: <168394@nixpkgs.nixlore.dev> <168394.patch.01be4d3e96e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168394#discussion_r851679989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
> @@ -26,16 +26,17 @@ in
> [...]
>      owner = "Ferdi265";
>      repo = "wl-mirror";
>      rev = "v${version}";
> -    hash = "sha256-ygzSLbzn4P/BdYbqUDduUGwSbRHeU/OBYOX2uznVy1g=";
> +    hash = "sha256-D5uUKaepcSW9v2x6uBeLGXAyuLorlt4Lb6lZD/prfp8=";
>    };
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
