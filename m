From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added package: adwaita-dark-amoled gtk theme
Date: Wed, 17 Aug 2022 16:28:03 +0000
Message-ID: <187146.rc948174793@nixpkgs.nixlore.dev>
In-Reply-To: <187146.patch.ce4ef848f0aa@nixpkgs.nixlore.dev>
References: <187146@nixpkgs.nixlore.dev> <187146.patch.ce4ef848f0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187146#discussion_r948174793
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-dark-amoled/default.nix b/pkgs/data/themes/adwaita-dark-amoled/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "A full black GTK theme, based on Adwaita.";
> +    homepage = "https://gitlab.com/tearch-linux/artworks/themes-and-icons/adwaita-dark-amoled";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.quantenzitrone ];

```suggestion
    maintainers = with maintainers; [ quantenzitrone ];
```
