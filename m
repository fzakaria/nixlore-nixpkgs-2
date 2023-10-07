From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Sat, 07 Oct 2023 15:09:00 +0000
Message-ID: <257225.rc1349532856@nixpkgs.nixlore.dev>
In-Reply-To: <257225.patch.99a06ca66a29@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev> <257225.patch.99a06ca66a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#discussion_r1349532856
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
> @@ -27,7 +27,7 @@ in stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
> -    sha256 = "sha256-K4P+A2u/Hbina4b3GP8T3wmPoQxiv88GuB4KZOb2+cA=";
> +    sha256 = "b/HUGh/2JhoMhGGTZH2OwUPoIUKFm/HP3GIpkCLOsq0=";

Please use the new hash format, `hash = "sha256-xyz...";`
