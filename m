From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-bin: rename from electron
Date: Wed, 01 Mar 2023 10:39:56 +0000
Message-ID: <218608.rc1121500547@nixpkgs.nixlore.dev>
In-Reply-To: <218608.patch.435086885c95@nixpkgs.nixlore.dev>
References: <218608@nixpkgs.nixlore.dev> <218608.patch.435086885c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218608#discussion_r1121500547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17170,23 +17170,40 @@ with pkgs;
> [...]
> +  electron_16 = electron_16-bin;
> +  electron_17 = electron_17-bin;
> +  electron_18 = electron_18-bin;
> +  electron_19 = electron_19-bin;
> +  electron_20 = electron_20-bin;
> +  electron_21 = electron_21-bin;
> +  electron_22 = electron_22-bin;
> +  electron_23 = electron_23-bin;

Can we move this into the electron directory? I don't want to eventually have an alias jungle like java does.
