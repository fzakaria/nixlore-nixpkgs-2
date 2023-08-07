From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-autoname-workspaces: init at 1.1.7
Date: Mon, 07 Aug 2023 11:23:13 +0000
Message-ID: <236515.rc1285735306@nixpkgs.nixlore.dev>
In-Reply-To: <236515.rc1285727685@nixpkgs.nixlore.dev>
References: <236515@nixpkgs.nixlore.dev> <236515.rc1285727685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236515#discussion_r1285735306
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix b/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-ueT85rKa2PGvp/R/ZXkDGUFIXyYNpDErg4W8WcXAPIw=";
> +
> +  meta = with lib; {
> +    description = "Automatically rename workspaces with icons of started applications";
> +    homepage = "https://github.com/hyprland-community/hyprland-autoname-workspaces";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ donovanglover ];
> +    mainProgram = "hyprland-autoname-workspaces";

Fixed
