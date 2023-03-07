From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: 4.14 -> 4.19
Date: Tue, 07 Mar 2023 02:13:47 +0000
Message-ID: <219880.rc1127268805@nixpkgs.nixlore.dev>
In-Reply-To: <219880.rc1127258885@nixpkgs.nixlore.dev>
References: <219880@nixpkgs.nixlore.dev> <219880.rc1127258885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219880#discussion_r1127268805
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
> @@ -84,6 +84,8 @@ let
>      amdfwtool = generic {
>        pname = "amdfwtool";
>        meta.description = "Create AMD firmware combination";
> +      buildInputs = [ openssl ];
> +      nativeBuildInputs = [ pkgconfig ];

Thanks!
