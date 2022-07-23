From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 13:33:12 +0000
Message-ID: <182218.rc928124269@nixpkgs.nixlore.dev>
In-Reply-To: <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.patch.7761d8aa5600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928124269
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +let
> +  dataDir = "var/lib/xppend1v2";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "xp-pen-deco-01-v2-driver";
> +  version = "3.2.3.220323-1";
> +  src = fetchzip {

```suggestion
  version = "3.2.3.220323-1";

  src = fetchzip {
```
