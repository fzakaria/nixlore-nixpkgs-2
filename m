From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-companion: init at 2023.4,2023.460
Date: Sun, 14 Jan 2024 18:44:24 +0000
Message-ID: <242047.rc1451784045@nixpkgs.nixlore.dev>
In-Reply-To: <242047.patch.d7982f96785d@nixpkgs.nixlore.dev>
References: <242047@nixpkgs.nixlore.dev> <242047.patch.d7982f96785d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242047#discussion_r1451784045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25940,6 +25940,8 @@ with pkgs;
>  
>    home-assistant-cli = callPackage ../servers/home-assistant/cli.nix { };
>  
> +  home-assistant-companion = callPackage ../servers/home-assistant/companion.nix { };

Shouldn't we place that outside of the server directory, possibly pkgs-by-name because it is a client side app and not really related to the server as that it is running on another device?
