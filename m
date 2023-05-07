From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Sun, 07 May 2023 00:02:59 +0000
Message-ID: <226522.rc1186761194@nixpkgs.nixlore.dev>
In-Reply-To: <226522.rc1186736474@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.rc1186736474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1186761194
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  src = fetchurl {
> +    url = "https://getpublii.com/download/Publii-${version}.deb";
> +    hash = "sha256-GHGXu/z2L4aJG1O1THPIxnRBdPJOIVuQsZP0zhjTZlo=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # dontWrapGApps = true;

Changed it, can you help me understand why I need it (if it works without) if I use makeWrapper now? I thought we just have the GAppsWrapper and wrap it with a Binary / ShellWrapper depending on the need?
