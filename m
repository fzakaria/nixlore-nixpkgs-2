From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayosd: init at unstable-2023-05-09
Date: Wed, 10 May 2023 06:08:53 +0000
Message-ID: <230872.rc1189398695@nixpkgs.nixlore.dev>
In-Reply-To: <230872.patch.cd736119562f@nixpkgs.nixlore.dev>
References: <230872@nixpkgs.nixlore.dev> <230872.patch.cd736119562f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230872#discussion_r1189398695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/osd.nix b/pkgs/applications/window-managers/sway/osd.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ErikReider";
> +    repo = "SwayOSD";
> +    rev = "5c2176ae6a01a18fdc2b0f5d5f593737b5765914";
> +    hash = "sha256-rh42J6LWgNPOWYLaIwocU1JtQnA5P1jocN3ywVOfYoc=";
> +  };
> +
> +  cargoHash = "sha256-/va3ES6HqFLh3+YFjyj8/x65wvkW0cU9v3fl6pEQ084=";

```bash
error: hash mismatch in fixed-output derivation '/nix/store/dgr665lippyx0w5wbi2arlngl7gzn3wz-swayosd-unstable-2023-05-09-vendor.tar.gz.drv':
         specified: sha256-/va3ES6HqFLh3+YFjyj8/x65wvkW0cU9v3fl6pEQ084=
            got:    sha256-ZcgrUcRQTcEYhw2mpJDuYDz3I/u/2Q+O60ajXYRMeow=
error: 1 dependencies of derivation '/nix/store/468kg6b16bdhy9563jy8czcziiaz8qb4-swayosd-unstable-2023-05-09.drv' failed to build
```
