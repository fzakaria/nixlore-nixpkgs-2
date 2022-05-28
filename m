From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: add maintainer script getHashes
Date: Sat, 28 May 2022 20:20:27 +0000
Message-ID: <174765.rc884174725@nixpkgs.nixlore.dev>
In-Reply-To: <174765.rc884146517@nixpkgs.nixlore.dev>
References: <174765@nixpkgs.nixlore.dev> <174765.rc884146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174765#discussion_r884174725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/getHashes.sh b/pkgs/shells/powershell/getHashes.sh
> @@ -0,0 +1,40 @@
> [...]
> +allOutput=""
> +
> +for plat in osx linux
> +do
> +    for arch in x64 arm64
> +    do
> +        dlDest=$(mktemp)
> +        exDest=$(mktemp -d)

https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/networking/instant-messengers/element/seshat/update.sh#L21
