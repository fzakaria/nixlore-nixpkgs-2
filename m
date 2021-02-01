From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: init at 1.7.14
Date: Mon, 01 Feb 2021 15:16:36 +0000
Message-ID: <107169.rc567902593@nixpkgs.nixlore.dev>
In-Reply-To: <107169.patch.5c3307466072@nixpkgs.nixlore.dev>
References: <107169@nixpkgs.nixlore.dev> <107169.patch.5c3307466072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107169#discussion_r567902593
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cjson/default.nix b/pkgs/development/libraries/cjson/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/DaveGamble/cJSON";
> +    description = "Ultralightweight JSON parser in ANSI C";
> +    license = with licenses; [ mit asl20 ];

cJSON licence is MIT

```suggestion
    license = licenses.mit;
```
