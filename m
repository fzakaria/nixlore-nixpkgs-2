From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.5.50499 -> 3.8.6.50504
Date: Tue, 23 May 2023 13:32:04 +0000
Message-ID: <233044.rc1202340847@nixpkgs.nixlore.dev>
In-Reply-To: <233044.patch.00253158de35@nixpkgs.nixlore.dev>
References: <233044@nixpkgs.nixlore.dev> <233044.patch.00253158de35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233044#discussion_r1202340847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -81,30 +82,43 @@ let
> [...]
> +  };
> +
> +in stdenvNoCC.mkDerivation {
> +  inherit pname version meta;
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion

```
isn't this a noop?
