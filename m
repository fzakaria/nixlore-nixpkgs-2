From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenmath: init at unstable-2023-03-05
Date: Sun, 05 Mar 2023 05:32:36 +0000
Message-ID: <219625.rc1125600978@nixpkgs.nixlore.dev>
In-Reply-To: <219625.patch.32b51c198f9a@nixpkgs.nixlore.dev>
References: <219625@nixpkgs.nixlore.dev> <219625.patch.32b51c198f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219625#discussion_r1125600978
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eigenmath/default.nix b/pkgs/applications/science/math/eigenmath/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 eigenmath "$out/bin/eigenmath"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib;{
> +    description = "Symbolic math app";

comment: this description is a bit vague, and could be made more descriptive
