From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.3.2 -> 3.14.12
Date: Tue, 29 Dec 2020 18:50:54 +0000
Message-ID: <107897.rc549811197@nixpkgs.nixlore.dev>
In-Reply-To: <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
References: <107897@nixpkgs.nixlore.dev> <107897.patch.63faa127df5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107897#discussion_r549811197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
> @@ -1,19 +1,19 @@
>  { stdenv, fetchurl, jre, makeWrapper }:
>  
>  stdenv.mkDerivation rec {
> -  name = "VASSAL-3.3.2";
> +  name = "VASSAL-3.4.12";

```suggestion
  pname = "VASSAL";
  version = "3.4.12";
```
