From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprint: init at 5.6.1
Date: Sun, 10 Sep 2023 20:31:26 +0000
Message-ID: <241474.rc1320857049@nixpkgs.nixlore.dev>
In-Reply-To: <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
References: <241474@nixpkgs.nixlore.dev> <241474.patch.8d2ae710d83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241474#discussion_r1320857049
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "5.6.1";
> +  src = fetchurl {
> +    url = "https://en.fss.flashforge.com/10000/software/01e7742d5a721201cd33d4f8c083b63b.deb";
> +    hash = "sha256-lvK4igv/L1zrqNtqbWtCyZrSZbkY8Ak/Li3NeVAH1YU=";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg wrapQtAppsHook ];
> +  buildInputs = [ libGLU ];

```suggestion
  nativeBuildInputs = [ autoPatchelfHook dpkg wrapQtAppsHook ];

  buildInputs = [ libGLU ];
```
