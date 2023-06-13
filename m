From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 07:09:06 +0000
Message-ID: <237494.rc1227632014@nixpkgs.nixlore.dev>
In-Reply-To: <237494.patch.cd587988357f@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev> <237494.patch.cd587988357f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#discussion_r1227632014
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/{applications,pixmaps}
> +
> +      cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +      cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
> +
> +      # Correcting undesired package naming:

This is not necessary since this is the default behavior.
