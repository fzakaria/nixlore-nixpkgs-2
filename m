From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] space-station-14-launcher: init at 0.20.5
Date: Thu, 13 Apr 2023 12:07:13 +0000
Message-ID: <222941.rc1165428112@nixpkgs.nixlore.dev>
In-Reply-To: <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
References: <222941@nixpkgs.nixlore.dev> <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222941#discussion_r1165428112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/default.nix b/pkgs/games/space-station-14-launcher/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +    selfContainedBuild = false;
> +
> +    projectFile = [
> +      "SS14.Loader/SS14.Loader.csproj"
> +      "SS14.Launcher/SS14.Launcher.csproj"
> +    ];
> +
> +    nugetDeps = ./deps.nix; # File generated with `nix-build -A space-station-14-launcher.passthru.fetch-deps`

This should ideally be put into an update script
