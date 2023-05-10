From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brewtarget: 2.3.1 -> 3.0.6
Date: Wed, 10 May 2023 13:57:19 +0000
Message-ID: <217648.rc1189953939@nixpkgs.nixlore.dev>
In-Reply-To: <217648.patch.2c9be9558273@nixpkgs.nixlore.dev>
References: <217648@nixpkgs.nixlore.dev> <217648.patch.2c9be9558273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217648#discussion_r1189953939
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/brewtarget/default.nix b/pkgs/applications/misc/brewtarget/default.nix
> @@ -1,28 +1,28 @@
> [...]
> -    sha256 = "14xmm6f8xmvypagx4qdw8q9llzmyi9zzfhnzh4kbbflhjbcr7isz";
> +    hash = "sha256-qgwzRjRVEk8hM1CmkoWrJT285RQnk5zq16dfSijai1Q=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ qtbase qttools qtmultimedia qtwebkit qtsvg ];
> +  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];
> +  buildInputs = [ boost xalanc xercesc ] ++

```suggestion
  buildInputs = [ boost curl xalanc xercesc ] ++
```
