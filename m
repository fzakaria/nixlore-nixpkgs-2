From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Fri, 20 Jan 2023 19:29:15 +0000
Message-ID: <210824.rc1082967663@nixpkgs.nixlore.dev>
In-Reply-To: <210824.rc1070542956@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev> <210824.rc1070542956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1082967663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -67,6 +74,7 @@ stdenv.mkDerivation rec {
>    '' else null;
>  
>    configureFlags = [
> +    "--sysconfdir=/etc"

It would not be `installFlags` would not affect what is hardcoded in the code, only the installation paths.
