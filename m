From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 15:57:50 +0000
Message-ID: <101533.rc514373636@nixpkgs.nixlore.dev>
In-Reply-To: <101533.rc512852192@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.rc512852192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r514373636
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3145,6 +3145,8 @@ in
>  
>    dev86 = callPackage ../development/compilers/dev86 { };
>  
> +  diagrams = with python3.pkgs; toPythonApplication diagrams;

I reverted this because, for this diagrams library, it does not make sense as an executable.
