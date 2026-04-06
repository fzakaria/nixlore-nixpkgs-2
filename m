From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 13:44:24 +0000
Message-ID: <181866.rc3039735998@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc3039203320@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc3039203320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039735998
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6217,8 +6217,52 @@ with pkgs;
> [...]
> +
> +  bulletml = callPackage ../development/libraries/bulletml { };
> +
> +  bwidget = callPackage ../development/libraries/bwidget { };
> +
> +  bzrtp = callPackage ../development/libraries/bzrtp { };
> +
> +  c-ares = callPackage ../development/libraries/c-ares { };

Fixed in 82d0363e4acc — removed all unrelated all-packages.nix entries introduced by both commits; faun and xu4 are auto-discovered via pkgs/by-name and do not need manual entries.
