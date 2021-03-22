From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kreative-square-fonts: init at unstable-2021-01-29
Date: Mon, 22 Mar 2021 00:20:03 +0000
Message-ID: <111238.rc598363367@nixpkgs.nixlore.dev>
In-Reply-To: <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev> <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238#discussion_r598363367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    install -Dm444 -t $out/share/fonts/truetype/ KreativeSquare/KreativeSquareSM.ttf
> +  '';
> +  sha256 = "15vvbbzv6b3jh7lxg77viycdd7yf3y8lxy54vs3rsrsxwncg0pak";
> +
> +  meta = with lib; {
> +    description = ''Kreative Square is a fullwidth scalable monospace font
> +    designed specifically to support pseudographics, semigraphics, and private
> +    use characters.'';

```suggestion
    description = "Fullwidth scalable monospace font designed specifically to support pseudographics, semigraphics, and private use characters";
```
