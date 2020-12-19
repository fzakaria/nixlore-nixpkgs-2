From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: init at 1.7.14
Date: Sat, 19 Dec 2020 18:39:14 +0000
Message-ID: <107169.rc546269342@nixpkgs.nixlore.dev>
In-Reply-To: <107169.rc546147826@nixpkgs.nixlore.dev>
References: <107169@nixpkgs.nixlore.dev> <107169.rc546147826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107169#discussion_r546269342
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cjson/default.nix b/pkgs/development/libraries/cjson/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/DaveGamble/cJSON";
> +    description = "Ultralightweight JSON parser in ANSI C ";
> +    license = licenses.mit;

```
license = with licenses; [ mit asl20 ];
```
