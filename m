From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:07:18 +0000
Message-ID: <166858.rc845006594@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845006594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/lxd-agent.nix b/pkgs/tools/admin/lxd/lxd-agent.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildGoPackage
> +, src, version
> +}:
> +
> +buildGoPackage rec {
> +  inherit version src;
> +
> +  pname = "lxd-agent";

```suggestion
  pname = "lxd-agent";
  inherit version src;
```
