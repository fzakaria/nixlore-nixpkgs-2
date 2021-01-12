From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 20:28:50 +0000
Message-ID: <108739.rc556067874@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.6938c706d811@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.6938c706d811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556067874
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -7,6 +7,7 @@
>  , withRandr ? stdenv.isLinux, libxcb
>  , withDrm ? stdenv.isLinux, libdrm
>  
> +, nixosTests

I guess you meant to add this to passthru?
