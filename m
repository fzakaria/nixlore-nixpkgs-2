From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Fri, 19 Feb 2021 13:03:01 +0000
Message-ID: <113303.rc579168775@nixpkgs.nixlore.dev>
In-Reply-To: <113303.rc578056256@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev> <113303.rc578056256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#discussion_r579168775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -23,15 +22,17 @@ in stdenv.mkDerivation rec {
>      sha256 = "1mlc25sd5rgj5xmzcllci47inmfdw7cp185fday6hc9rwqkqmnaw";
>    };
>  
> -  patches = [ ./smartmontools.patch ];
> +  patches = [
> +    # fixes darwin build

The suggestion is from nixpkgs-hammering.
