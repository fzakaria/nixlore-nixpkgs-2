From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] imagemagick: make 7.0 default
Date: Mon, 22 Feb 2021 17:36:42 +0000
Message-ID: <114007.rc580446745@nixpkgs.nixlore.dev>
In-Reply-To: <114007.patch.10ba3c20a7bd@nixpkgs.nixlore.dev>
References: <114007@nixpkgs.nixlore.dev> <114007.patch.10ba3c20a7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114007#discussion_r580446745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -3,11 +3,11 @@
> [...]
>  , ocrSupport ?  false, tesseract ? null
> -, imwriSupport? true,  imagemagick7 ? null
> +, imwriSupport? true,  imagemagick ? null
>  }:
>  
>  assert ocrSupport   -> tesseract != null;
> -assert imwriSupport -> imagemagick7 != null;
> +assert imwriSupport -> imagemagick != null;

```suggestion
```
