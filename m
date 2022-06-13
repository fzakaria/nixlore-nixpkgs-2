From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 2.3.40 -> 3.0.4
Date: Mon, 13 Jun 2022 10:41:40 +0000
Message-ID: <168505.rc895576098@nixpkgs.nixlore.dev>
In-Reply-To: <168505@nixpkgs.nixlore.dev>
References: <168505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168505#discussion_r895576098
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ngrok-3/default.nix b/pkgs/tools/networking/ngrok-3/default.nix
> @@ -42,6 +42,6 @@ stdenv.mkDerivation {
>      homepage = "https://ngrok.com/";
>      license = licenses.unfree;
>      platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
> -    maintainers = [ maintainers.bobvanderlinden ];
> +    maintainers = [ maintainers.bobvanderlinden maintainers.brodes ];

```suggestion
    maintainers = with maintainers; [ bobvanderlinden brodes ];
```
