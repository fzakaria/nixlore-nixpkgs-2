From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 14:29:15 +0000
Message-ID: <113731.rc580291990@nixpkgs.nixlore.dev>
In-Reply-To: <113731.rc580247009@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev> <113731.rc580247009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#discussion_r580291990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -63,7 +67,7 @@ mkDerivation rec {
>    meta = with lib; {
>      description = "Nextcloud themed desktop client";
>      homepage = "https://nextcloud.com";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Plus;

This usually gets squashed together anyway to keep the commit count lower.
