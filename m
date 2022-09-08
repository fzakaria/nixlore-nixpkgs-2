From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Thu, 08 Sep 2022 15:14:26 +0000
Message-ID: <186697.rc966097978@nixpkgs.nixlore.dev>
In-Reply-To: <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.patch.e7a66a4a2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r966097978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +        Quarto is an open-source scientific and technical publishing system built on Pandoc.
> +        Quarto documents are authored using markdown, an easy to write plain text format.
> +    '';
> +    homepage = "https://quarto.org/";
> +    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${finalAttrs.version}";
> +    license = licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ mrtarantoga ];
> +    platforms = platforms.linux ++ platforms.x86;

```suggestion
    platforms = [ "x86_64-linux" ];
```
