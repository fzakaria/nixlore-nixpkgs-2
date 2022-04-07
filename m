From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:07:34 +0000
Message-ID: <166858.rc845006803@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845006803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd.nix b/pkgs/tools/admin/lxd/lxd.nix
> @@ -0,0 +1,46 @@
> [...]
> +, installShellFiles
> +, version, src
> +}:
> +
> +buildGoPackage rec {
> +  inherit version src;
> +
> +  pname = "lxd-unwrapped";

```suggestion
  pname = "lxd-unwrapped";
  inherit version src;
```
