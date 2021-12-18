From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: 12.3.1 -> 13.0.0
Date: Sat, 18 Dec 2021 16:42:14 +0000
Message-ID: <151213.rc771842997@nixpkgs.nixlore.dev>
In-Reply-To: <151213.patch.65ecda9c9726@nixpkgs.nixlore.dev>
References: <151213@nixpkgs.nixlore.dev> <151213.patch.65ecda9c9726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151213#discussion_r771842997
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
> @@ -8,31 +8,34 @@ let allVersions = with lib; flip map
>    # N.B. Versions in this list should be ordered from newest to oldest.
>    [
>      {
> -      version = "12.3.1";
> +      version = "13.0.0";

I think the point of having multiple options is to accommodate people owning licenses for different versions.
