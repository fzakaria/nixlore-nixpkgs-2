From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: init at 2.3.2
Date: Thu, 14 Oct 2021 18:29:16 +0000
Message-ID: <141656.rc729239047@nixpkgs.nixlore.dev>
In-Reply-To: <141656.patch.028d78ea58c4@nixpkgs.nixlore.dev>
References: <141656@nixpkgs.nixlore.dev> <141656.patch.028d78ea58c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141656#discussion_r729239047
X-GitHub-Login: Mic92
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

```suggestion
  dontConfigure = true;
  enableParallelBuilding = true;
```
