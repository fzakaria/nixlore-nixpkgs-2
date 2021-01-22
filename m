From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: Add installCheckPhase
Date: Fri, 22 Jan 2021 17:49:59 +0000
Message-ID: <110517.rc562801414@nixpkgs.nixlore.dev>
In-Reply-To: <110517.patch.01c7adc8731c@nixpkgs.nixlore.dev>
References: <110517@nixpkgs.nixlore.dev> <110517.patch.01c7adc8731c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110517#discussion_r562801414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
> @@ -17,7 +17,7 @@ let
>          inherit sha256;
>        };
>  
> -      phases = "installPhase";
> +      phases = [ "installPhase" "installCheckPhase" ];

Please never overwrite phases and disable the one you do not want to use.
