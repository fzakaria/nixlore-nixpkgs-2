From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Wed, 22 Jun 2022 18:52:25 +0000
Message-ID: <178507.rc904124753@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r904124753
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -0,0 +1,63 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Open-source alternative of Discord desktop's \"app.asar\".";
> +    homepage = "https://openasar.dev";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pedrohlc ];
> +    platforms = platforms.linux ++ platforms.darwin; # same ones as nodejs

```suggestion
    platforms = nodejs-16_x.meta.platforms;
```
