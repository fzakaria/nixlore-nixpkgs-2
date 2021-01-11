From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove ufraw and the gimp plugin
Date: Mon, 11 Jan 2021 01:20:30 +0000
Message-ID: <108993.rc554653376@nixpkgs.nixlore.dev>
In-Reply-To: <108993@nixpkgs.nixlore.dev>
References: <108993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108993#discussion_r554653376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
> @@ -18,8 +19,11 @@
>  , zlib
>  
>  , addThumbnailer ? false
> +, withGimpPlugin ? true
>  }:
>  
> +assert withGimpPlugin -> gimp != null;
> +

```suggestion
```
