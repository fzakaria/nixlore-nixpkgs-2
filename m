From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] varnish: bump, add patches for CVE-2021-36740
Date: Wed, 28 Jul 2021 18:19:36 +0000
Message-ID: <131512.rc678547134@nixpkgs.nixlore.dev>
In-Reply-To: <131512.patch.8d894f90d48d@nixpkgs.nixlore.dev>
References: <131512@nixpkgs.nixlore.dev> <131512.patch.8d894f90d48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131512#discussion_r678547134
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -12,6 +12,8 @@ let
>          inherit sha256;
>        };
>  
> +      patches = extraPatches;

do we need the `extra` if we're going to overwrite everything anyway?
```suggestion
      inherit patches;
```
