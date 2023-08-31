From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 18:12:58 +0000
Message-ID: <252600.rc1312023110@nixpkgs.nixlore.dev>
In-Reply-To: <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.patch.ee2157c015e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312023110
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
> @@ -0,0 +1,95 @@
> [...]
> +  env = {
> +    MEME_BINGO_BASE = cfg.baseUrl;
> +    MEME_BINGO_PORT = toString cfg.port;
> +  };
> +in {
> +  options = {
> +    services.meme-bingo-web = {
> +      enable = mkEnableOption (lib.mdDoc ''

```suggestion
      enable = mkEnableOption (mdDoc ''
```

And declare `mdDoc` above.
For consistency.
