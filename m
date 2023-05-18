From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add updateScript to various packages
Date: Thu, 18 May 2023 21:01:37 +0000
Message-ID: <231747.rc1198300196@nixpkgs.nixlore.dev>
In-Reply-To: <231747.rc1198269972@nixpkgs.nixlore.dev>
References: <231747@nixpkgs.nixlore.dev> <231747.rc1198269972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231747#discussion_r1198300196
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

Of course, you're absolutely right. I didn't really understand that part about `callPackage`, even though I've used it like that before 😅.
