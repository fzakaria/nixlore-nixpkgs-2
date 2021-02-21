From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberpunk-neon: init at b4b293c
Date: Sun, 21 Feb 2021 18:53:19 +0000
Message-ID: <113928.rc579848999@nixpkgs.nixlore.dev>
In-Reply-To: <113928.patch.8dc155570771@nixpkgs.nixlore.dev>
References: <113928@nixpkgs.nixlore.dev> <113928.patch.8dc155570771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113928#discussion_r579848999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/cyberpunk-neon/default.nix b/pkgs/data/themes/cyberpunk-neon/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +        # terminal
> +        mkdir -p $out/share/konsole
> +        cp terminal/konsole/cyberpunk-neon.colorscheme $out/share/konsole
> +        mkdir -p $out/share/tilix/schemes
> +        cp terminal/tilix/cyberpunk-neon.json $out/share/tilix/schemes
> +    '';
> +
> +    meta = with stdenv.lib; {

```suggestion
    meta = with lib; {
```
