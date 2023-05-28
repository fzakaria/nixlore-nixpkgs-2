From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdkmanager: init at 0.6.5
Date: Sun, 28 May 2023 18:03:36 +0000
Message-ID: <231324.rc1208614973@nixpkgs.nixlore.dev>
In-Reply-To: <231324.patch.998f085ff972@nixpkgs.nixlore.dev>
References: <231324@nixpkgs.nixlore.dev> <231324.patch.998f085ff972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231324#discussion_r1208614973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10898,6 +10898,8 @@ self: super: with self; {
>  
>    sdds = callPackage ../development/python-modules/sdds { };
>  
> +  sdkmanager = callPackage ../development/python-modules/sdkmanager { };

If this is not a python library, please remove this line
