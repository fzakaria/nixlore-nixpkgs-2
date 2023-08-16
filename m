From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cursor: init at 2.0.0
Date: Wed, 16 Aug 2023 21:36:04 +0000
Message-ID: <249423.rc1296453874@nixpkgs.nixlore.dev>
In-Reply-To: <249423.rc1296193191@nixpkgs.nixlore.dev>
References: <249423@nixpkgs.nixlore.dev> <249423.rc1296193191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249423#discussion_r1296453874
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/google-cursor/default.nix b/pkgs/data/icons/google-cursor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/share/icons
> +    cp -r GoogleDot-* $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "An opensource cursor theme inspired by Google.";
> +    homepage = "https://github.com/ful1e5/Google_Cursor";
> +    license = licenses.gpl3;

Should now be fixed.
