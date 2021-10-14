From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: init at 2.3.2
Date: Thu, 14 Oct 2021 19:12:25 +0000
Message-ID: <141656.rc729268757@nixpkgs.nixlore.dev>
In-Reply-To: <141656.rc729239047@nixpkgs.nixlore.dev>
References: <141656@nixpkgs.nixlore.dev> <141656.rc729239047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141656#discussion_r729268757
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/proxysql/default.nix b/pkgs/servers/sql/proxysql/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    libgcrypt
> +    openssl
> +    zlib
> +  ];
> +
> +  GIT_VERSION = version;
> +
> +  dontConfigure = true;

```
commit feb56dbf8c41ce0090c5f77f1057faa1b2dcd754
Author: ajs124 <git@ajs124.de>
Date:   Tue Jul 13 17:38:15 2021 +0200

    4 proxysql: build failed on hydra with parallel enabled
    
    fix by not enabling anymore

```
