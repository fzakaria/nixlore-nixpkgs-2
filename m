From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Wed, 01 Mar 2023 03:12:56 +0000
Message-ID: <218923.rc1121083602@nixpkgs.nixlore.dev>
In-Reply-To: <218923@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1121083602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -13,7 +13,7 @@ npmInstallHook() {
>      while IFS= read -r file; do
>          local dest="$packageOut/$(dirname "$file")"
>          mkdir -p "$dest"
> -        cp "$file" "$dest"
> +        cp "apps/cli/$file" "$dest"

@winterqt Any suggestion for how to make this work with workspaces?
