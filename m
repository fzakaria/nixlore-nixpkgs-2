From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: add pysocks dependency
Date: Wed, 06 Sep 2023 01:21:16 +0000
Message-ID: <253528.rc1316579875@nixpkgs.nixlore.dev>
In-Reply-To: <253528.patch.91a60adfb75d@nixpkgs.nixlore.dev>
References: <253528@nixpkgs.nixlore.dev> <253528.patch.91a60adfb75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253528#discussion_r1316579875
X-GitHub-Login: NickCao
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

But upstream says `python-socks[asyncio]`? https://github.com/mautrix/telegram/blob/806eea53eb1ad85a33c5e0a1261edc7a294dc251/optional-requirements.txt#L28
