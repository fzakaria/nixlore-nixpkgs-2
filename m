From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimgolf: init at 0.5.0
Date: Fri, 04 Mar 2022 23:03:12 +0000
Message-ID: <157642.rc819973591@nixpkgs.nixlore.dev>
In-Reply-To: <157642.patch.0c8d67761f1c@nixpkgs.nixlore.dev>
References: <157642@nixpkgs.nixlore.dev> <157642.patch.0c8d67761f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157642#discussion_r819973591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vimgolf/default.nix b/pkgs/games/vimgolf/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  meta = with lib;
> +    {
> +      description = "A game that tests Vim efficiency";
> +      homepage = "https://vimgolf.com";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ leungbk ];
> +      platforms = platforms.unix;
> +    };

```suggestion
  meta = with lib; {
    description = "A game that tests Vim efficiency";
    homepage = "https://vimgolf.com";
    license = licenses.mit;
    maintainers = with maintainers; [ leungbk ];
    platforms = platforms.unix;
  };
```
