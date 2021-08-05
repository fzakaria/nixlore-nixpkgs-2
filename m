From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnschef: init at 0.4
Date: Thu, 05 Aug 2021 13:06:42 +0000
Message-ID: <131092.rc683434347@nixpkgs.nixlore.dev>
In-Reply-To: <131092.rc676055233@nixpkgs.nixlore.dev>
References: <131092@nixpkgs.nixlore.dev> <131092.rc676055233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131092#discussion_r683434347
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2541,6 +2541,10 @@ in
>  
>    dgen-sdl = callPackage ../misc/emulators/dgen-sdl { };
>  
> +  dnschef = callPackage ../tools/networking/dnschef {
> +    inherit (python3Packages) buildPythonApplication dnslib;

python3Packages.callPackage it is.  Also removed python3Packages from the parameter list.
