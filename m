From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-bgrt-plymouth: init at unstable-2023-03-10
Date: Thu, 13 Apr 2023 00:41:48 +0000
Message-ID: <220505.rc1164807097@nixpkgs.nixlore.dev>
In-Reply-To: <220505.patch.5ef40489a99e@nixpkgs.nixlore.dev>
References: <220505@nixpkgs.nixlore.dev> <220505.patch.5ef40489a99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220505#discussion_r1164807097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/nixos-bgrt-plymouth/default.nix b/pkgs/data/themes/nixos-bgrt-plymouth/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "nixos-bgrt-plymouth";
> +  version = "unstable-2023-03-10";
> +
> +  src = fetchFromGitHub {
> +    repo = "plymouth-theme-nixos-bgrt";

Normally we were owner first because it is first in the URL
