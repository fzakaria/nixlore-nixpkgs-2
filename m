From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Thu, 11 Nov 2021 13:13:39 +0000
Message-ID: <144574.rc747488305@nixpkgs.nixlore.dev>
In-Reply-To: <144574.rc743210438@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev> <144574.rc743210438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#discussion_r747488305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/textpieces/default.nix b/pkgs/applications/misc/textpieces/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, json-glib
> +, libadwaita
> +, libgee
> +, wayland
> +, nix-update-script
> +}:
> +let
> +  pythonEnv = python39.withPackages (p: [ p.pyyaml ]);

Right now python3 points to python39 and in the future if we change the default python version we do not want to cleanup explicit pints unless necessary.
