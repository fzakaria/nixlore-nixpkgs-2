From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinywl: init at 0.14.0
Date: Thu, 24 Jun 2021 13:21:00 +0000
Message-ID: <128011.rc657941613@nixpkgs.nixlore.dev>
In-Reply-To: <128011.patch.d59a508701fc@nixpkgs.nixlore.dev>
References: <128011@nixpkgs.nixlore.dev> <128011.patch.d59a508701fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128011#discussion_r657941613
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/tinywl/default.nix b/pkgs/applications/window-managers/tinywl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir -p $out/bin
> +    cp tinywl $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/swaywm/wlroots/tree/master/tinywl";
> +    description = ''"minimum viable product" Wayland compositor based on wlroots.'';

Nitpick: The description shouldn't end with a period.
Maybe ``''A "minimum viable product" Wayland compositor based on wlroots''`` (prefixed with "A " it's capitalized and looks a bit less strange IMO)?
