From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 02 Oct 2020 02:19:27 +0000
Message-ID: <99004.rc498593363@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e6bc641ef45e@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e6bc641ef45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r498593363
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
> @@ -1,28 +1,24 @@
> [...]
> -		"ttf2woff2": "^3.0.0",
> -		"typo-geom": "^0.8.0",
> -		"unicode-13.0.0": "^0.8.0",
> -		"unorm": "^1.6.0",
> -		"verda": "^1.0.1",
> -		"which": "^2.0.2"
> -	}
> +  "name": "iosevka",

```suggestion
  "name": "iosevka-build-deps",
```
