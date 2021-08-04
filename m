From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting-udev-rules: add Lekker Edition rules
Date: Wed, 04 Aug 2021 14:52:31 +0000
Message-ID: <124380.rc682693065@nixpkgs.nixlore.dev>
In-Reply-To: <124380.patch.8f7aecf9ec37@nixpkgs.nixlore.dev>
References: <124380@nixpkgs.nixlore.dev> <124380.patch.8f7aecf9ec37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124380#discussion_r682693065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-udev-rules/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wooting-udev-rules";
> -  version = "20190601";
> +  version = "20210525";
>  
>    # Source: https://wooting.helpscoutdocs.com/article/68-wootility-configuring-device-access-for-wootility-under-linux-udev-rules
>    src = [ ./wooting.rules ];

Please use dontUnpack instead of overwriting unpackPhase.
