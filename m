From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nova: init at 3.6.2
Date: Tue, 18 Apr 2023 14:16:17 +0000
Message-ID: <226840.rc1170109527@nixpkgs.nixlore.dev>
In-Reply-To: <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
References: <226840@nixpkgs.nixlore.dev> <226840.patch.d61e778a8bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226840#discussion_r1170109527
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nova/default.nix b/pkgs/applications/networking/cluster/nova/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nova";

```suggestion
  pname = "nova";
```
