From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] readline80 -> readline81
Date: Wed, 10 Mar 2021 23:04:12 +0000
Message-ID: <108721.rc591936851@nixpkgs.nixlore.dev>
In-Reply-To: <108721.patch.ea3bdfcebe8a@nixpkgs.nixlore.dev>
References: <108721@nixpkgs.nixlore.dev> <108721.patch.ea3bdfcebe8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108721#discussion_r591936851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/8.1.nix b/pkgs/development/libraries/readline/8.1.nix
> @@ -20,19 +20,19 @@ stdenv.mkDerivation rec {
> [...]
>    patches =
>      [ ./link-against-ncurses.patch
>        ./no-arch_only-6.3.patch
>      ]
>      ++ upstreamPatches;
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
