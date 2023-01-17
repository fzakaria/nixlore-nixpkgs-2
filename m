From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 17 Jan 2023 14:16:06 +0000
Message-ID: <208826.rc1072263753@nixpkgs.nixlore.dev>
In-Reply-To: <208826.patch.38cb19ace8a9@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.patch.38cb19ace8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1072263753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -51,7 +79,7 @@ stdenv.mkDerivation rec {
>  
>      homepage = "https://teeworlds.com/";
>      license = "BSD-style, see `license.txt'";
> -    maintainers = with lib.maintainers; [ astsmtl ];
> -    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ astsmtl Luflosi ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
