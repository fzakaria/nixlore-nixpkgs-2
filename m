From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meme-bingo-web: fixed documentation for baseUrl option; updated meme-bingo-web
Date: Thu, 28 Sep 2023 03:30:34 +0000
Message-ID: <255383.rc1339475579@nixpkgs.nixlore.dev>
In-Reply-To: <255383.patch.dfd120537d6b@nixpkgs.nixlore.dev>
References: <255383@nixpkgs.nixlore.dev> <255383.patch.dfd120537d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255383#discussion_r1339475579
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
> @@ -22,7 +22,7 @@ in {
> 
>        baseUrl = mkOption {
>          description = mdDoc ''
> -          URL to be used for the HTML <base> element on all HTML routes.
> +          URL to be used for the HTML \<base> element on all HTML routes.

```suggestion
          URL to be used for the HTML \<base\> element on all HTML routes.
```
A quick `rg "\\\<"` shows [other](https://github.com/NixOS/nixpkgs/blob/b58b0b0311f083da10dbb936539fe1cb85c1a6fb/nixos/modules/services/networking/ndppd.nix#L111) `mdDoc`s that also escape `<text>` like this.
