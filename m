From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Tue, 15 Jun 2021 01:08:36 +0000
Message-ID: <126894.rc651375363@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.936168eee567@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.936168eee567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r651375363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/flashtool/default.nix b/pkgs/development/mobile/flashtool/default.nix
> @@ -12,11 +12,12 @@
> [...]
> +  version = "0.9.14.0";
>  
>    src = requireFile {
>      url = "http://dfiles.eu/files/n8c1c3pgc";
> -    name = "flashtool-0.9.14.0-linux.tar.7z";
> +    name = "${pname}-${version}-linux.tar.7z";
>      sha256 = "0mfjdjj7clz2dhkg7lzy1m8hk8ngla7zgcryf51aki1gnpbb2zc1";
>    };

Please update the tar xf to command to ``tar xf ${pname}-${version}-linux.tar``
