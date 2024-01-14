From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Sun, 14 Jan 2024 15:59:24 +0000
Message-ID: <259294.rc1451758467@nixpkgs.nixlore.dev>
In-Reply-To: <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1451758467
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/EliverLara/candy-icons";
> +    description = "Sweet gradient icons";
> +    longDescription = "An icon theme colored with sweet gradients";
> +    license = licenses.gpl3;

license should be corrected to gl3Only or gplPlus depending on what upstream chose
