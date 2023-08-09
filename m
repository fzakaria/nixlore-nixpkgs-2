From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 14:22:37 +0000
Message-ID: <247256.rc1288573840@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288573840
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31747,6 +31747,9 @@ with pkgs;
>  
>    xrdp = callPackage ../applications/networking/remote/xrdp { };
>  
> +  pulseaudio-module-xrdp = callPackage ../applications/networking/remote/xrdp/pulseaudio-module-xrdp { };
> +
> +

Extra spaces here.
