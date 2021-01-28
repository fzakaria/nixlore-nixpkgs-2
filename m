From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-isns: 0.99 -> 0.100
Date: Thu, 28 Jan 2021 14:17:56 +0000
Message-ID: <111009.rc566127884@nixpkgs.nixlore.dev>
In-Reply-To: <111009.patch.1e160f932157@nixpkgs.nixlore.dev>
References: <111009@nixpkgs.nixlore.dev> <111009.patch.1e160f932157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111009#discussion_r566127884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-isns/default.nix b/pkgs/os-specific/linux/open-isns/default.nix
> @@ -20,10 +33,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "iSNS server and client for Linux";
> -    license = lib.licenses.lgpl21;
> -    homepage = "https://github.com/gonzoleeman/open-isns";
> -    platforms = lib.platforms.linux;
> +    license = licenses.lgpl21;

lgpl21Only or lgpl21Plus?
