From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains: 4.2.0 -> 4.4.0
Date: Sat, 13 Feb 2021 17:56:52 +0000
Message-ID: <112994.rc575694605@nixpkgs.nixlore.dev>
In-Reply-To: <112994.patch.7eaa45b2b06d@nixpkgs.nixlore.dev>
References: <112994@nixpkgs.nixlore.dev> <112994.patch.7eaa45b2b06d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112994#discussion_r575694605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
> @@ -1,27 +1,32 @@
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "Proxifier for SOCKS proxies";
>      homepage = "http://proxychains.sourceforge.net";
> -    license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

It would be cool if you could add yourself as a maintainer.
