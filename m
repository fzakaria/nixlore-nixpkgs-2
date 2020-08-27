From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modem-manager-gui: 0.0.19.1 -> 0.0.20
Date: Thu, 27 Aug 2020 00:53:56 +0000
Message-ID: <96418.rc477819701@nixpkgs.nixlore.dev>
In-Reply-To: <96418.rc477777400@nixpkgs.nixlore.dev>
References: <96418@nixpkgs.nixlore.dev> <96418.rc477777400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96418#discussion_r477819701
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -18,22 +18,14 @@
> [...]
> -  version = "0.0.19.1";
> +  version = "0.0.20";
>  
>    src = fetchhg {
> -    url = "https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui";
> -    rev = "version ${version}";
> -    sha256 = "11iibh36567814h2bz41sa1072b86p1l13xyj670pwkh9k8kw8fd";
> +    url = "http://hg.code.sf.net/p/modem-manager-gui/code";

So, I could fetch it from another distro, like Debian (https://salsa.debian.org/debian/modem-manager-gui).
