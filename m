From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chemtool: init at 1.6.14
Date: Wed, 03 Feb 2021 10:08:54 +0000
Message-ID: <111697.rc569286453@nixpkgs.nixlore.dev>
In-Reply-To: <111697.patch.4661238e7991@nixpkgs.nixlore.dev>
References: <111697@nixpkgs.nixlore.dev> <111697.patch.4661238e7991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111697#discussion_r569286453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fig2dev/default.nix b/pkgs/applications/graphics/fig2dev/default.nix
> @@ -1,5 +1,15 @@
> [...]
> +, libpng
> +, makeWrapper
> +, coreutils
> +, bc
> +, gnugrep
> +, gawk
> +, gnused 
> +} :

```suggestion
}:
```
