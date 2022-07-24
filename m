From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion-palette: init at 3.3.9
Date: Sun, 24 Jul 2022 09:45:48 +0000
Message-ID: <182215.rc928229042@nixpkgs.nixlore.dev>
In-Reply-To: <182215.rc928135766@nixpkgs.nixlore.dev>
References: <182215@nixpkgs.nixlore.dev> <182215.rc928135766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182215#discussion_r928229042
X-GitHub-Login: foo-dogsquared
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

Done, seeing this is also how some applications like [Foliate](https://github.com/NixOS/nixpkgs/blob/c8ee69fb01f979e8980e1517c06eac8236776e85/pkgs/applications/office/foliate/default.nix) are packaged due to lengthy executable names. Though, I named the symlink `emulsion-palette` since there is [another package](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/graphics/emulsion/default.nix) with the same binary.
