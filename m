From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svp: init at 4.5.210-2
Date: Tue, 23 Jan 2024 09:20:46 +0000
Message-ID: <254332.rc1462963151@nixpkgs.nixlore.dev>
In-Reply-To: <254332.r1838258842@nixpkgs.nixlore.dev>
References: <254332@nixpkgs.nixlore.dev> <254332.r1838258842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254332#discussion_r1462963151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svp-bin/package.nix b/pkgs/by-name/sv/svp-bin/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    ln -s ${desktopFile} $out/share/applications/svp-manager4.desktop
> +    ln -s ${svp-dist}/share/icons $out/share/icons
> +  '';
> +
> +  passthru.mpv = mpvForSVP;
> +
> +  meta = with lib; {
> +    description = "SmoothVideo Project 4 (SVP4)";

The description should contain more than the acronym expansion.
