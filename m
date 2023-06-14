From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-transition-table: init at 0.2.6
Date: Wed, 14 Jun 2023 14:38:19 +0000
Message-ID: <228396.rc1229730422@nixpkgs.nixlore.dev>
In-Reply-To: <228396.patch.b1b38397f74e@nixpkgs.nixlore.dev>
References: <228396@nixpkgs.nixlore.dev> <228396.patch.b1b38397f74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228396#discussion_r1229730422
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -36,6 +36,8 @@
>  
>    obs-source-record = callPackage ./obs-source-record.nix { };
>  
> +  obs-transition-table = qt6Packages.callPackage ./obs-transition-table.nix { };
> +
>    obs-teleport = callPackage ./obs-teleport { };

That does not look correctly sorted.
