From: "brecert" <brecert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Mon, 08 Nov 2021 02:27:16 +0000
Message-ID: <144574.rc744367165@nixpkgs.nixlore.dev>
In-Reply-To: <144574.rc743210438@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev> <144574.rc743210438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#discussion_r744367165
X-GitHub-Login: brecert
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

May I ask what your reasoning for changing python39 to python3 is?
