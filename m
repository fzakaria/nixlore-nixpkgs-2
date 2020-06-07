From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Sun, 07 Jun 2020 12:09:04 +0000
Message-ID: <89689.rc436356468@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r436356468
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  PKG_CONFIG = "${pkg-config}/bin/pkg-config";
> +
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +  ];
> +
> +  buildInputs = with pkgs; [

ditto
