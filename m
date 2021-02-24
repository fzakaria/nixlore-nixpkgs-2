From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Wed, 24 Feb 2021 23:30:01 +0000
Message-ID: <114016.rc582380650@nixpkgs.nixlore.dev>
In-Reply-To: <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
References: <114016@nixpkgs.nixlore.dev> <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016#discussion_r582380650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
> @@ -1,33 +1,46 @@
> [...]
> +    util-linux # Needs blkid in configure script (note that this is not provided by util-linux-compat)
>    ];
>  
>    nativeBuildInputs = [ extra-cmake-modules ];
>  
>    dontWrapQtApps = true;
>  
>    meta = with lib; {

license, description and homepage are missing.
