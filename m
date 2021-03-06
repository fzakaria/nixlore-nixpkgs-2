From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Sat, 06 Mar 2021 20:26:49 +0000
Message-ID: <95863.rc588927168@nixpkgs.nixlore.dev>
In-Reply-To: <95863.rc588921394@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.rc588921394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r588927168
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14603,6 +14603,10 @@ in
>  
>    pybind11 = pythonPackages.pybind11;
>  
> +  pylode = callPackage ../misc/pylode {
> +    inherit python3Packages;

Oh right, I removed it
