From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol-db: 20220903 -> 20230124
Date: Thu, 02 Feb 2023 00:50:57 +0000
Message-ID: <213391.rc1093895025@nixpkgs.nixlore.dev>
In-Reply-To: <213391.rc1093858126@nixpkgs.nixlore.dev>
References: <213391@nixpkgs.nixlore.dev> <213391.rc1093858126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213391#discussion_r1093895025
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/ddccontrol-db/default.nix b/pkgs/data/misc/ddccontrol-db/default.nix
> @@ -1,31 +1,25 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-OmroJ2AEQdELE2Wuk1qPXzp+/9RUUULrEAdEpmXrJxw=";
> +    sha256 = "sha256-coKdlV2DCZ0S3hg9bQEfE9/FaUbFX5w6IMj/kAqERic=";
>    };
>  
>    preConfigure = ''
>      ./autogen.sh
>    '';

It seems to work with and without it, seems the bug-fix for sed you mention is from 2017 - so I would go without it we will see on further updates if the file will get relevant?
