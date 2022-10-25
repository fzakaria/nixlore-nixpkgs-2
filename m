From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Tue, 25 Oct 2022 06:07:51 +0000
Message-ID: <193920.rc1004041701@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc993152424@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc993152424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r1004041701
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://hmcl.huangyuhui.net/";
> +    description = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
> +    longDescription = ''
> +      HMCL is a cross-platform Minecraft launcher which supports Mod Management, Game Customizing, Auto Installing (Forge, Fabric, Quilt, LiteLoader and OptiFine), Modpack Creating, UI Customization, and more.
> +    '';
> +    license = licenses.gpl3Plus;
> +    sourceProvenance = sourceProvenance;

Changed, thanks.
