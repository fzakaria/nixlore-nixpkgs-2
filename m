From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Sun, 31 Jan 2021 19:10:46 +0000
Message-ID: <111487.rc567469975@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r567469975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>      ln -sf $lib/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} $python/${python.sitePackages}/z3/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary}
>    '';
>  
> -  outputs = [ "out" "lib" "dev" "python" ]
> +  outputs = [ "out" "lib" "dev" "python" ];

I don't think this evals.
