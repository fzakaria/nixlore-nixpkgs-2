From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] damask: init at 0.1.3
Date: Sun, 30 Jul 2023 08:26:30 +0000
Message-ID: <216932.rc1278530322@nixpkgs.nixlore.dev>
In-Reply-To: <216932.patch.5939243f8180@nixpkgs.nixlore.dev>
References: <216932@nixpkgs.nixlore.dev> <216932.patch.5939243f8180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216932#discussion_r1278530322
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/damask/default.nix b/pkgs/applications/graphics/damask/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, pkg-config
> +, vala
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "damask";
> +  version = "0.1.3";

```suggestion
  version = "0.2.0";
```
