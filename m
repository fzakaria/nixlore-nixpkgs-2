From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Tue, 23 Jan 2024 09:23:05 +0000
Message-ID: <254332.rc1462966228@nixpkgs.nixlore.dev>
In-Reply-To: <254332.r1838258842@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev> <254332.r1838258842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#discussion_r1462966228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp-bin/package.nix b/pkgs/by-name/sv/svp-bin/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    unshareIpc = false;
> +    unsharePid = false;
> +    unshareNet = false;
> +    unshareUts = false;
> +    unshareCgroup = false;
> +  };
> +
> +  desktopFile = writeText "svp-manager4.desktop" ''

Please use makeDesktopItem instead of constructing this manual
