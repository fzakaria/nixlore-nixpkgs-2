From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] refactor hyprwm
Date: Tue, 18 Oct 2022 00:37:49 +0000
Message-ID: <196339.rc997616458@nixpkgs.nixlore.dev>
In-Reply-To: <196339.rc996564235@nixpkgs.nixlore.dev>
References: <196339@nixpkgs.nixlore.dev> <196339.rc996564235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196339#discussion_r997616458
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 ../hyprctl/hyprctl ./Hyprland -t $out/bin
> +
> +    runHook postInstall
> +  '';

For now I am merely concentrating all Hypr projects (including the X11 one) in the same directory.
Nonetheless, it is a good idea.
