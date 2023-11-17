From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Fri, 17 Nov 2023 23:15:58 +0000
Message-ID: <244777.rc1397981458@nixpkgs.nixlore.dev>
In-Reply-To: <244777.patch.ddd668a4249c@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev> <244777.patch.ddd668a4249c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#discussion_r1397981458
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17579,6 +17579,10 @@ with pkgs;
>      jre = jre8;
>    };
>  
> +  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cling { })
> +    cpp11-kernel cpp14-kernel cpp17-kernel cpp2a-kernel;
> +  xeus-cling = callPackage ../applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix { };

same remark as https://github.com/NixOS/nixpkgs/pull/171202/files#r1397979118
