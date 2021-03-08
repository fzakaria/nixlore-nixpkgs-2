From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oranchelo-icon-theme: init at 0.8.0.1
Date: Mon, 08 Mar 2021 01:11:06 +0000
Message-ID: <115374.rc589119705@nixpkgs.nixlore.dev>
In-Reply-To: <115374.patch.64f91849d483@nixpkgs.nixlore.dev>
References: <115374@nixpkgs.nixlore.dev> <115374.patch.64f91849d483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115374#discussion_r589119705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/oranchelo-icon-theme/default.nix b/pkgs/data/icons/oranchelo-icon-theme/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/share/icons
> +    cp -r $Oranchelo* $out/share/icons/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Oranchelo icon theme";
> +    homepage = "https://github.com/OrancheloTeam/oranchelo-icon-theme";
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
