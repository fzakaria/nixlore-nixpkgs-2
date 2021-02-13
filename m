From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains: 4.2.0 -> 4.4.0
Date: Sat, 13 Feb 2021 19:48:31 +0000
Message-ID: <112994.rc575706064@nixpkgs.nixlore.dev>
In-Reply-To: <112994.rc575694605@nixpkgs.nixlore.dev>
References: <112994@nixpkgs.nixlore.dev> <112994.rc575694605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112994#discussion_r575706064
X-GitHub-Login: fabaff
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

Hmm, yes. I should be the one that removes the warning suppression when it's fixed upstream.
