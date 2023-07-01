From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] catppuccin-sddm: init unstable-2022-12-03
Date: Sat, 01 Jul 2023 23:50:21 +0000
Message-ID: <240990.rc1249011144@nixpkgs.nixlore.dev>
In-Reply-To: <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev> <240990.patch.517edfbaeaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990#discussion_r1249011144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix b/pkgs/applications/display-managers/sddm/sddm-catppuccin.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "bde6932e1ae0f8fdda76eff5c81ea8d3b7d653c0";
> +    sha256 = "ceaK/I5lhFz6c+UafQyQVJIzzPxjmsscBgj8130D4dE=";
> +  };
> +
> +  meta = {
> +    description = "Soothing pastel theme for SDDM";
> +    homepage = "https://github.com/catppuccin/sddm";
> +    maintainers = [ ];

Maintainer must be set.
