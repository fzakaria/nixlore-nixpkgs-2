From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptraf-ng: 1.1.4 -> 1.2.1
Date: Mon, 28 Dec 2020 13:09:03 +0000
Message-ID: <107793.rc549342293@nixpkgs.nixlore.dev>
In-Reply-To: <107793.patch.c4b7f5d7a683@nixpkgs.nixlore.dev>
References: <107793@nixpkgs.nixlore.dev> <107793.patch.c4b7f5d7a683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107793#discussion_r549342293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iptraf-ng/default.nix b/pkgs/applications/networking/iptraf-ng/default.nix
> @@ -1,24 +1,25 @@
> -{ stdenv, fetchurl, ncurses }:
> +{ stdenv, fetchFromGitHub, ncurses }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.1.4";
> +  version = "v1.2.1";

The version should be 

```suggestion
  version = "1.2.1";
```

See
