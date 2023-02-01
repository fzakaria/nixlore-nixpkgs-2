From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol-db: 20220903 -> 20230124
Date: Wed, 01 Feb 2023 23:47:35 +0000
Message-ID: <213391.rc1093858126@nixpkgs.nixlore.dev>
In-Reply-To: <213391.patch.b7a2f2fcc34d@nixpkgs.nixlore.dev>
References: <213391@nixpkgs.nixlore.dev> <213391.patch.b7a2f2fcc34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213391#discussion_r1093858126
X-GitHub-Login: NickCao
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

This may or may not be still required.
Upstream is doing something beyond by knowledge in autogen.sh: https://github.com/ddccontrol/ddccontrol-db/blob/5e5d382ac6fd0a57f4694cf13c7e829e7168d3fa/autogen.sh#L14
Please double check.
