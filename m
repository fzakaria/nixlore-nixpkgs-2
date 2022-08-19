From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added package: adwaita-dark-amoled gtk theme
Date: Fri, 19 Aug 2022 13:58:56 +0000
Message-ID: <187146.rc950220079@nixpkgs.nixlore.dev>
In-Reply-To: <187146.rc950199521@nixpkgs.nixlore.dev>
References: <187146@nixpkgs.nixlore.dev> <187146.rc950199521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187146#discussion_r950220079
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-dark-amoled/default.nix b/pkgs/data/themes/adwaita-dark-amoled/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "A full black GTK3 theme, based on Adwaita";
> +    homepage = "https://gitlab.com/tearch-linux/artworks/themes-and-icons/adwaita-dark-amoled";
> +    license = licenses.gpl3;

As far as I can tell, there is nothing specified in the repository. What is the default fallback, only or plus?
