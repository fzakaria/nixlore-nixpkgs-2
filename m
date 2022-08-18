From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added package: adwaita-dark-amoled gtk theme
Date: Thu, 18 Aug 2022 05:18:21 +0000
Message-ID: <187146.rc948658140@nixpkgs.nixlore.dev>
In-Reply-To: <187146.patch.ce4ef848f0aa@nixpkgs.nixlore.dev>
References: <187146@nixpkgs.nixlore.dev> <187146.patch.ce4ef848f0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187146#discussion_r948658140
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adwaita-dark-amoled/default.nix b/pkgs/data/themes/adwaita-dark-amoled/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    mkdir -p $out/share/themes/Adwaita-dark-amoled
> +    cp -r . $out/share/themes/Adwaita-dark-amoled
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "A full black GTK theme, based on Adwaita.";

meta.description should not end with a period

https://nixos.org/manual/nixpkgs/stable/#var-meta-description
