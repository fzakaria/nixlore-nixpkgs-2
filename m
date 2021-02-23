From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 14:53:05 +0000
Message-ID: <114024.rc581102794@nixpkgs.nixlore.dev>
In-Reply-To: <114024.rc581049605@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.rc581049605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581102794
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -49,6 +49,11 @@ let
>      [ (toString gcc.cc.lib)
>      ];
>  
> +  ldconfig = writeScriptBin "ldconfig" ''
> +    #!${pkgs.stdenv.shell}

Done.
