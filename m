From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Mon, 21 Dec 2020 01:59:14 +0000
Message-ID: <107227.rc546473707@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.5c56cfd61b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r546473707
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub
> +, pkgconfig, autoreconfHook
> +, libtirpc, rpcsvc-proto, avahi, libxml2
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "liblxi-1.13";

```suggestion
  pname = "liblxi";
  version = "1.13";
```
