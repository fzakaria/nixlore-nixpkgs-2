From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-autoname-workspaces: init at 1.1.7
Date: Mon, 07 Aug 2023 11:12:15 +0000
Message-ID: <236515.rc1285725546@nixpkgs.nixlore.dev>
In-Reply-To: <236515.patch.172e75745187@nixpkgs.nixlore.dev>
References: <236515@nixpkgs.nixlore.dev> <236515.patch.172e75745187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236515#discussion_r1285725546
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix b/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "hyprland-autoname-workspaces";
> +  version = "1.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "hyprland-community";
> +    repo = pname;

```suggestion
    repo = "hyprland-autoname-workspaces";
```

Most people prefer to use a string instead of the pname variable since repo name and pname arent really related but it's not a blocker just a suggestion.
