From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:27:22 +0000
Message-ID: <160960.rc810552615@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810552615
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    mkdir -p $out/share/pixmaps
> +    install -Dm644 $src/icon.svg $out/share/pixmaps/multimc.svg
> +    install -Dm755 $src/multimc.desktop $out/share/applications/multimc.desktop
> +  '';
> +
> +  meta = with lib; {
> +    description = "Free, open source launcher and instance manager for Minecraft";

```suggestion
    description = "Open source launcher and instance manager for Minecraft";
 ```
