From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Tue, 21 Mar 2023 00:32:09 +0000
Message-ID: <200951.rc1142797124@nixpkgs.nixlore.dev>
In-Reply-To: <200951.rc1021519899@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.rc1021519899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1142797124
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
>  passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ];
>  ```
>  
> -The script will be run with the `UPDATE_NIX_NAME`, `UPDATE_NIX_PNAME`, `UPDATE_NIX_OLD_VERSION` and `UPDATE_NIX_ATTR_PATH` environment variables set respectively to the name, pname, old version and attribute path of the package it is supposed to update.
> +Finally, the attribute can be an attribute set, which, in addition to the command, can optionally provide the canonical attribute path to use for the list of extra features the script supports.

Thanks. Converted the whole section into a list as well as deprosified and elaborated the descriptions of attributes.
