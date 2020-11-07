From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 07 Nov 2020 12:54:31 +0000
Message-ID: <97683.rc519174766@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r519174766
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
> @@ -87,4 +91,20 @@ in with builtins; {
>      ];
>    };
>  
> +  # 6.2 and later versions should always use CMake
> +  # ------------------------------------------------------
> +
> +  foundationdb62 = cmakeBuild62 {
> +    version = "6.2.25";

I think it should be freshened to the latest.
