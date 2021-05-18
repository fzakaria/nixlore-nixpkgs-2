From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefer `pname` and `version` in `mkDerivation`s instead of `name`
Date: Tue, 18 May 2021 07:55:54 +0000
Message-ID: <123438.rc634135893@nixpkgs.nixlore.dev>
In-Reply-To: <123438.rc634094916@nixpkgs.nixlore.dev>
References: <123438@nixpkgs.nixlore.dev> <123438.rc634094916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123438#discussion_r634135893
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jboss/default.nix b/pkgs/servers/http/jboss/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchurl, jdk }:
>  
>  stdenv.mkDerivation {
> -  name = "jboss-as-7.1.1.Final";
> +  pname = "jboss-as";
> +  version = "7.1.1.Final";
>    src = fetchurl {
>      url = "https://download.jboss.org/jbossas/7.1/jboss-as-7.1.1.Final/jboss-as-7.1.1.Final.tar.gz";

Done in https://github.com/NixOS/nixpkgs/pull/123438/commits/a8f24f8ed468bf721e5a233401d9cf44c7da6412.
