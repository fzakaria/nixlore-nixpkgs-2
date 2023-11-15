From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:22:52 +0000
Message-ID: <260580.rc1394067984@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391332727@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391332727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394067984
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cmake
> +  ];
> +
> +  meta = {
> +    homepage = "http://www.tslib.org";
> +    description = "C library for filtering touchscreen events";
> +    license = lib.licenses.lgpl21;
> +    platforms = [ "x86_64-linux" ];

I can understand that but platforms isn't intended to be used like that. Set the platforms to the maximum that should work based on the app's properties.
