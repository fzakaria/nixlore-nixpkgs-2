From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-color-emoji: init at unstable-2020-04-13
Date: Wed, 29 Jul 2020 04:36:55 +0000
Message-ID: <94125.rc462032902@nixpkgs.nixlore.dev>
In-Reply-To: <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev> <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125#discussion_r462032902
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/apple-color-emoji
> +    cp *.ttf $out/share/fonts/apple-color-emoji
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Color typeface used by iOS and macOS to display emoji";
> +    homepage = https://github.com/samuelngs/apple-emoji-linux;

Please quote URLs. See https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md
```suggestion
    homepage = "https://github.com/samuelngs/apple-emoji-linux";
```
