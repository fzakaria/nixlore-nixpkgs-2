From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linode-cli: 2.15.0 -> 5.0.1
Date: Thu, 08 Apr 2021 19:46:26 +0000
Message-ID: <118842.rc610045491@nixpkgs.nixlore.dev>
In-Reply-To: <118842.patch.e6053abb871f@nixpkgs.nixlore.dev>
References: <118842@nixpkgs.nixlore.dev> <118842.patch.e6053abb871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118842#discussion_r610045491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -13,31 +13,23 @@
> [...]
>      rev = version;
> -    sha256 = "06iz9xjj6h1ry176558488fl9j18a5vf724zh4cxlcksdy72dnna";
> +    sha256 = "sha256-zelopRaHaDCnbYA/y7dNMBh70g0+wuc6t9LH/VLaUIk=";
>    };
>  
> -  patches = [
> -    # make enum34 depend on python version
> -    ( fetchpatch {

Please remove fetchpatch from inputs.
