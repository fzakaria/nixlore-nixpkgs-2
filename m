From: "puddly" <puddly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zigpy-znp: 0.4.0 -> 0.5.1
Date: Wed, 05 May 2021 01:49:17 +0000
Message-ID: <121743.rc626210615@nixpkgs.nixlore.dev>
In-Reply-To: <121743.patch.c7b7ae485d8e@nixpkgs.nixlore.dev>
References: <121743@nixpkgs.nixlore.dev> <121743.patch.c7b7ae485d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121743#discussion_r626210615
X-GitHub-Login: puddly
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

The GitHub redirect is still valid for now but the correct URL is https://github.com/zigpy/zigpy-znp (the organization changed from `zha-ng` to `zigpy`). It seems like this would also apply to line 24 as well.
