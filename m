From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: add tests and remove application/backends
Date: Sun, 17 Jul 2022 21:28:55 +0000
Message-ID: <181889.rc922897786@nixpkgs.nixlore.dev>
In-Reply-To: <181889.rc922897331@nixpkgs.nixlore.dev>
References: <181889@nixpkgs.nixlore.dev> <181889.rc922897331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181889#discussion_r922897786
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29109,8 +29109,6 @@ with pkgs;
>  
>    taxi = callPackage ../applications/networking/ftp/taxi { };
>  
> -  taxi-cli = with python3Packages; toPythonApplication taxi;

 I noticed the cli part is already bundled directly in the repo thanks to a flake. I feel like having the cli also in the nixpkgs would duplicate this effort and increase the maintenance complexity of this package.
