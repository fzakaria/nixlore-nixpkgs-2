From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: make package name, pname and old version available to the update script
Date: Tue, 27 Sep 2022 01:10:16 +0000
Message-ID: <193126.rc980636189@nixpkgs.nixlore.dev>
In-Reply-To: <193126.patch.1f239257c536@nixpkgs.nixlore.dev>
References: <193126@nixpkgs.nixlore.dev> <193126.patch.1f239257c536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193126#discussion_r980636189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,7 +309,7 @@ The attribute can also contain a list, a script followed by arguments to be pass
>  passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ];
>  ```
>  
> -The script will be run with `UPDATE_NIX_ATTR_PATH` environment variable set to the attribute path it is supposed to update.
> +The script will be run with the `UPDATE_NIX_NAME`, `UPDATE_NIX_PNAME`, `UPDATE_NIX_OLD_VERSION` and `UPDATE_NIX_ATTR_PATH` environment variables set respectively to the name, pname, old version and attribute path it is supposed to update.

Maybe something like “it is supposed to update” → “of the package it is supposed to update”
