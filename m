From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 14 Aug 2022 20:58:47 +0000
Message-ID: <186697.rc945341824@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945336064@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945336064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945341824
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "Open-source scientific and technical publishing system built on Pandoc. ";
> +    longDescription = ''
> +        Quarto is an open-source scientific and technical publishing system built on Pandoc.
> +        Quarto documents are authored using markdown, an easy to write plain text format.
> +    '';
> +    homepage = "https://quarto.org/";
> +    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl2;

Solved in [b29176f11449dd4b084d3e59c8bf61856485067f](https://github.com/NixOS/nixpkgs/pull/186697/commits/b29176f11449dd4b084d3e59c8bf61856485067f)
