From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:57:30 +0000
Message-ID: <127003.rc652830040@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.58a2d4b666be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652830040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mysocketw/default.nix b/pkgs/development/libraries/mysocketw/default.nix
> @@ -1,9 +1,10 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "mysocketw-031026";
> +stdenv.mkDerivation rec {
> +  pname = "mysocketw";
> +  version = "031026";
>    src = fetchurl {
> -    url = "http://www.digitalfanatics.org/cal/socketw/files/SocketW031026.tar.gz";
> +    url = "http://www.digitalfanatics.org/cal/socketw/files/SocketW${version}.tar.gz";

```suggestion
    url = "https://www.digitalfanatics.org/cal/socketw/files/SocketW${version}.tar.gz";
```
