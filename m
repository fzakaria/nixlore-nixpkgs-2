From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf5: init at 5.0.15
Date: Fri, 14 Jul 2023 17:23:36 +0000
Message-ID: <243437.rc1263969393@nixpkgs.nixlore.dev>
In-Reply-To: <243437.patch.eb5117f4083a@nixpkgs.nixlore.dev>
References: <243437@nixpkgs.nixlore.dev> <243437.patch.eb5117f4083a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243437#discussion_r1263969393
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dnf5/default.nix b/pkgs/tools/package-management/dnf5/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, sdbus-cpp
> +, sqlite
> +, systemd
> +, toml11
> +, zchunk
> +}:
> +
> +

Why 2 empty lines here?
