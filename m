From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: 1.2.0 -> 1.3.4
Date: Sun, 24 Apr 2022 01:18:51 +0000
Message-ID: <169799.rc857051241@nixpkgs.nixlore.dev>
In-Reply-To: <169799.rc857049901@nixpkgs.nixlore.dev>
References: <169799@nixpkgs.nixlore.dev> <169799.rc857049901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169799#discussion_r857051241
X-GitHub-Login: Artturin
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

i use `match case` in the program so 3.10 is required
