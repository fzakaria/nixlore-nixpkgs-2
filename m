From: "kayhide" <kayhide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Thu, 15 Jun 2023 08:19:53 +0000
Message-ID: <218239.rc1230628540@nixpkgs.nixlore.dev>
In-Reply-To: <218239.rc1230602886@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.rc1230602886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1230628540
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    # If it is not existing, the build script tries to download it and fails.
> +    cp ${bwidget.src} external/src/${bwidget.tgz}
> +
> +    cp system/Make.sys-shared Make.sys
> +  '';
> +
> +  buildPhase = ''
> +    make all

Done.
I did it for the configure phase as well.
