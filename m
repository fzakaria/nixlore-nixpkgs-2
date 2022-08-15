From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 15 Aug 2022 05:38:21 +0000
Message-ID: <186697.rc945436156@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945436156
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "Open-source scientific and technical publishing system built on Pandoc. ";
> +    longDescription = ''
> +        Quarto is an open-source scientific and technical publishing system built on Pandoc.
> +        Quarto documents are authored using markdown, an easy to write plain text format.
> +    '';
> +    homepage = "https://quarto.org/";
> +    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl2;

The license is GPLv2 or later, `gpl2Plus`.
