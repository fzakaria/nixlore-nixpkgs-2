From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Mon, 01 Mar 2021 13:42:01 +0000
Message-ID: <114507.rc584719564@nixpkgs.nixlore.dev>
In-Reply-To: <114507.rc584094356@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.rc584094356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r584719564
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # is a non-ELF executable.
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +      wrapQtApp "$out/bin/vimiv"
> +  '';
> +
> +  meta = with lib; {
> +    description = "";

Done.
