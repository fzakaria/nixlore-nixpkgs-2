From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: 1.2.0 -> 1.3.4
Date: Sun, 24 Apr 2022 00:56:32 +0000
Message-ID: <169799.rc857049901@nixpkgs.nixlore.dev>
In-Reply-To: <169799.patch.b99ffee0c16f@nixpkgs.nixlore.dev>
References: <169799@nixpkgs.nixlore.dev> <169799.patch.b99ffee0c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169799#discussion_r857049901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17724,7 +17724,7 @@ with pkgs;
>  
>    hydraAntLogger = callPackage ../development/libraries/java/hydra-ant-logger { };
>  
> -  hydra-check = with python3.pkgs; toPythonApplication hydra-check;
> +  hydra-check = with python310.pkgs; toPythonApplication hydra-check;

If it still works on 3.9 we shouldn't bump this.
