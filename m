From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: add maintainer script getHashes
Date: Sat, 28 May 2022 18:58:16 +0000
Message-ID: <174765.rc884167450@nixpkgs.nixlore.dev>
In-Reply-To: <174765.rc884146517@nixpkgs.nixlore.dev>
References: <174765@nixpkgs.nixlore.dev> <174765.rc884146517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174765#discussion_r884167450
X-GitHub-Login: schuelermine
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

I don’t know how to do that.
