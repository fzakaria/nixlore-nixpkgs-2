From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Mon, 07 Mar 2022 16:46:25 +0000
Message-ID: <163131.rc820896361@nixpkgs.nixlore.dev>
In-Reply-To: <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
References: <163131@nixpkgs.nixlore.dev> <163131.patch.783d2679e5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163131#discussion_r820896361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/chibi/default.nix b/pkgs/development/interpreters/chibi/default.nix
> @@ -1,10 +1,8 @@
> [...]
>    version = "0.10";
> -  name = "chibi-scheme-${version}";
> -in
> -stdenv.mkDerivation {
> -  inherit name;
> +  pname = "chibi-scheme";
>  
>    meta = {

Because meta wasn't last I thought that package is empty 😂
