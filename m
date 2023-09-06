From: "malvex" <malvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: add pysocks dependency
Date: Wed, 06 Sep 2023 03:26:38 +0000
Message-ID: <253528.rc1316671601@nixpkgs.nixlore.dev>
In-Reply-To: <253528.rc1316579875@nixpkgs.nixlore.dev>
References: <253528@nixpkgs.nixlore.dev> <253528.rc1316579875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253528#discussion_r1316671601
X-GitHub-Login: malvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -60,6 +60,8 @@ python.pkgs.buildPythonPackage rec {
>      prometheus-client
>      # sqlite
>      aiosqlite
> +    # proxy support
> +    pysocks

I have verified manually that it works, the bridge contacts telegram servers through http_proxy, I was able to log-in and send and receive messages just fine
