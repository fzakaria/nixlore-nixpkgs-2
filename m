From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Thu, 04 Nov 2021 21:18:27 +0000
Message-ID: <144574.rc743210438@nixpkgs.nixlore.dev>
In-Reply-To: <144574.patch.99f1599c2e64@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev> <144574.patch.99f1599c2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#discussion_r743210438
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

```suggestion
  pythonEnv = python3.withPackages (p: [ p.pyyaml ]);
```
