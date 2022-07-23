From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion-palette: init at 3.3.9
Date: Sat, 23 Jul 2022 15:33:43 +0000
Message-ID: <182215.rc928135766@nixpkgs.nixlore.dev>
In-Reply-To: <182215.patch.dd0424b027c4@nixpkgs.nixlore.dev>
References: <182215@nixpkgs.nixlore.dev> <182215.patch.dd0424b027c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182215#discussion_r928135766
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion-palette/default.nix b/pkgs/applications/graphics/emulsion-palette/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    gtk3 # We're only using it for the gtk-update-icon-cache utility.
> +    json-glib
> +    libadwaita
> +    libgee
> +  ];
> +
> +  meta = with lib; {
> +    mainProgram = "io.github.lainsce.Emulsion";

I think we should symlink the binary to just `emulsion`/`emulsion-palette` as well, seeing how this is a bit lengthy.
