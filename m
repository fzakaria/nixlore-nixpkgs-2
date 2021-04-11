From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Sun, 11 Apr 2021 14:08:40 +0000
Message-ID: <119081.rc611194276@nixpkgs.nixlore.dev>
In-Reply-To: <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.patch.dca0aec9b820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r611194276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ git ];
> +  buildInputs = [ libftdi ];
> +
> +  sourceRoot = "source/software";
> +  makefile = "Makefile.linux";
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  preInstall = ''

```suggestion
  postPatch = ''
```
