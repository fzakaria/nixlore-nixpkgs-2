From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HentaiAtHome: use default JDK with ZGC support
Date: Fri, 17 Jun 2022 16:54:09 +0000
Message-ID: <178019.rc900335169@nixpkgs.nixlore.dev>
In-Reply-To: <178019.patch.0ada41cd5266@nixpkgs.nixlore.dev>
References: <178019@nixpkgs.nixlore.dev> <178019.patch.0ada41cd5266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178019#discussion_r900335169
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/HentaiAtHome/default.nix b/pkgs/applications/misc/HentaiAtHome/default.nix
> @@ -27,11 +46,12 @@ buildGraalvmNativeImage rec {
> [...]
>  
> +  strictDeps = true;
> +
>    meta = with lib; {
>      homepage = "https://ehwiki.org/wiki/Hentai@Home";
>      description =
>        "Hentai@Home is an open-source P2P gallery distribution system which reduces the load on the E-Hentai Galleries";
> -    sourceProvenance = with sourceTypes; [ binaryBytecode ];

Appears clean now by my estimation :+1:
