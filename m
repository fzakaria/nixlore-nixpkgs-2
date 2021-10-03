From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: init at 0.95a-RC15
Date: Sun, 03 Oct 2021 00:11:22 +0000
Message-ID: <140064.rc720745410@nixpkgs.nixlore.dev>
In-Reply-To: <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
References: <140064@nixpkgs.nixlore.dev> <140064.patch.cfd7037d2a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140064#discussion_r720745410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = with xorg; [
> +    alsa-lib
> +    libXxf86vm
> +  ];
> +
> +  doBuild = false;

```suggestion
  dontBuild = true;
```
