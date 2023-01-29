From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findex: init at 0.7.1
Date: Sun, 29 Jan 2023 14:51:57 +0000
Message-ID: <211336.rc1089982657@nixpkgs.nixlore.dev>
In-Reply-To: <211336.patch.eec584d627fe@nixpkgs.nixlore.dev>
References: <211336@nixpkgs.nixlore.dev> <211336.patch.eec584d627fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211336#discussion_r1089982657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38711,4 +38711,7 @@ with pkgs;
>    resgate = callPackage ../servers/resgate { };
>  
>    oversteer = callPackage ../applications/misc/oversteer { };
> +
> +  findex = callPackage ../applications/misc/findex { };

This must be sorted.
