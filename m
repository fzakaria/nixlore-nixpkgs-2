From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 15:54:07 +0000
Message-ID: <166135.rc851346040@nixpkgs.nixlore.dev>
In-Reply-To: <166135.patch.6701dd6a4dd5@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.patch.6701dd6a4dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851346040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -18,6 +18,7 @@
>  
>    # Apache
>    apache = [
> +    "https://dlcdn.apache.org/"

The commit of this file should be prefixed with ``mirrors: ``.
