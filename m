From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 06:55:46 +0000
Message-ID: <154051.rc780742267@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780719729@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780719729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780742267
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1195,6 +1195,11 @@ mapAliases ({
>      Its new location is obs-studio-plugins.wlrobs.
>    '';
>  
> +  # Added 2022-01-08
> +  multimc = throw ''
> +    multimc has been replaced with a fork. mutltimc is now polymc.
> +  '';

fixed
