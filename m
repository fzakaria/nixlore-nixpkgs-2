From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Wed, 27 Jan 2021 08:50:51 +0000
Message-ID: <110900.rc565126993@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r565126993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    license = with lib.licenses; [
> +      agpl3Plus               # code
> +      cc-by-sa-30             # jmdict/kanjidic
> +      unfreeRedistributable   # pitch data from wadoku is non-commercial :(
> +    ];
> +    maintainers = [ lib.maintainers.obfusk ];
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
    license = with licenses; [
      agpl3Plus               # code
      cc-by-sa-30             # jmdict/kanjidic
      unfreeRedistributable   # pitch data from wadoku is non-commercial :(
    ];
    maintainers = [ maintainers.obfusk ];
    platforms = platforms.linux;
  };
```
