From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Tue, 20 Sep 2022 09:26:35 +0000
Message-ID: <186697.rc975107814@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r975107814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out/bin
> +      mkdir -p $out/share
> +
> +      rm -r bin/tools
> +      mv bin/vendor/import_map.json bin

What does import_map.json have to do in $out/bin?
