From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: disable autoupdate
Date: Wed, 06 Sep 2023 17:42:47 +0000
Message-ID: <253669.rc1317629869@nixpkgs.nixlore.dev>
In-Reply-To: <253669.patch.efb0b2f9c736@nixpkgs.nixlore.dev>
References: <253669@nixpkgs.nixlore.dev> <253669.patch.efb0b2f9c736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253669#discussion_r1317629869
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -58,6 +58,8 @@ pythonPackages.buildPythonApplication rec {
>      pyyaml
>    ];
>  
> +  setupPyGlobalFlags = [ "build" "--disable-autoupdate" ];

I’m unfamiliar with Python packaging and not confident about adding `build` here. Is there a more correct way to configure this?
