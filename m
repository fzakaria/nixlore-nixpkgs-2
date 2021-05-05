From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zigpy-znp: 0.4.0 -> 0.5.1
Date: Wed, 05 May 2021 06:06:55 +0000
Message-ID: <121743.rc626271858@nixpkgs.nixlore.dev>
In-Reply-To: <121743.rc626210615@nixpkgs.nixlore.dev>
References: <121743@nixpkgs.nixlore.dev> <121743.rc626210615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121743#discussion_r626271858
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
> @@ -3,50 +3,53 @@
> [...]
>    ];
>  
> +  pythonImportsCheck = [ "zigpy_znp" ];
> +
>    meta = with lib; {
> -    description = "A library for zigpy which communicates with TI ZNP radios";
> +    description = "Python library for zigpy which communicates with TI ZNP radios";
>      homepage = "https://github.com/zha-ng/zigpy-znp";

Thanks, updated.
