From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Fri, 20 Jan 2023 23:43:40 +0000
Message-ID: <210824.rc1083142040@nixpkgs.nixlore.dev>
In-Reply-To: <210824.rc1070542956@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev> <210824.rc1070542956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1083142040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -67,6 +74,7 @@ stdenv.mkDerivation rec {
>    '' else null;
>  
>    configureFlags = [
> +    "--sysconfdir=/etc"

but we want to change what is hardcoded in the code.
