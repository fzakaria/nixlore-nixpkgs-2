From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 107.1 -> 111.1
Date: Thu, 16 Mar 2023 02:10:33 +0000
Message-ID: <221091.rc1138004823@nixpkgs.nixlore.dev>
In-Reply-To: <221091.patch.7215a8208c0c@nixpkgs.nixlore.dev>
References: <221091@nixpkgs.nixlore.dev> <221091.patch.7215a8208c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221091#discussion_r1138004823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
> @@ -1,48 +1,34 @@
> [...]
> -      sha256 = "nQuOMOwBu8QvfwDSuTz64SQhr2dF9qXt2NarbIU55tU=";
> -    })
> -  ];
> -
> -  cargoSha256 = "1jg9x5adz1lbqdwnzld4xg4igzmh90nd9xm287cgkvh5fbmsjfjv";
> +  cargoSha256 = "S8zeOB+S5ZTuHqWNjxDIa4ev24ose/fByYwPrhR9OY8=";
>  
> -  nativeBuildInputs = [ clang pkg-config protobuf python3 wayland-scanner ];

Hey, they stopped exec'ing `clang` in their `build.rs`, hooray.
