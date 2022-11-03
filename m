From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: use toPythonApplication (fixes #198736)
Date: Thu, 03 Nov 2022 11:42:26 +0000
Message-ID: <198739.rc1012793800@nixpkgs.nixlore.dev>
In-Reply-To: <198739.patch.81bc5f7e4f9d@nixpkgs.nixlore.dev>
References: <198739@nixpkgs.nixlore.dev> <198739.patch.81bc5f7e4f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198739#discussion_r1012793800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3429,7 +3429,7 @@ with pkgs;
>  
>    cloudflared = callPackage ../applications/networking/cloudflared { };
>  
> -  cloudflare-dyndns = python3Packages.cloudflare-dyndns;
> +  cloudflare-dyndns = python3Packages.callPackage ../applications/networking/cloudflare-dyndns { };

This food use to pythonApplication
