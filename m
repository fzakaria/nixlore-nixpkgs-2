From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Thu, 18 May 2023 21:04:16 +0000
Message-ID: <231747.rc1198302971@nixpkgs.nixlore.dev>
In-Reply-To: <231747.rc1198269972@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev> <231747.rc1198269972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#discussion_r1198302971
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -51,6 +51,16 @@
> [...]
> +# Updater
> +, writeShellScript
> +, curl
> +, gnugrep
> +, gnused
> +, gnupg
> +, nix
> +, common-updater-scripts

Btw, did you see my comment here? https://github.com/NixOS/nixpkgs/pull/231708#issuecomment-1546856364
