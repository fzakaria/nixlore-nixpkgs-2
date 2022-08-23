From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ndi: 4 -> 5.5.1
Date: Tue, 23 Aug 2022 19:02:28 +0000
Message-ID: <181614.rc953007931@nixpkgs.nixlore.dev>
In-Reply-To: <181614.rc922708611@nixpkgs.nixlore.dev>
References: <181614@nixpkgs.nixlore.dev> <181614.rc922708611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181614#discussion_r953007931
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/default.nix b/pkgs/development/libraries/ndi/default.nix
> @@ -1,15 +1,16 @@
> [...]
> +  majorVersion = builtins.head (builtins.splitVersion version);
> +  installerName = "Install_NDI_SDK_v${majorVersion}_Linux";
>  
>    src = requireFile rec {
> -    name    = "InstallNDISDK_v${version}_Linux.tar.gz";
> -    sha256  = "181ypfj1bl0kljzrfr6037i14ykg2y4plkzdhym6m3z7kcrnm1fl";
> +    name    = "${installerName}.tar.gz";
> +    sha256  = "1ypkk2861m21v3ysjmwfwqz2pghc3bbmh4v80nkv983wb7yqmjlv";

Hah, no worries :+1: Hopefully the update script will help...
