From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: unbreak
Date: Mon, 12 Jul 2021 20:56:05 +0000
Message-ID: <129868.rc668250139@nixpkgs.nixlore.dev>
In-Reply-To: <129868.rc667707440@nixpkgs.nixlore.dev>
References: <129868@nixpkgs.nixlore.dev> <129868.rc667707440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129868#discussion_r668250139
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -12,11 +12,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "termius";
> -  version = "7.1.0";
> +  version = "7.15.1";
>  
>    src = fetchurl {
> -    url = "https://deb.termius.com/pool/main/t/termius-app/termius-app_${version}_amd64.deb";

Thanks! i did not know that command
