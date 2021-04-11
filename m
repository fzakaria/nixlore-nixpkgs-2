From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.9.3 -> 4.99.0
Date: Sun, 11 Apr 2021 07:48:50 +0000
Message-ID: <119005.rc611147300@nixpkgs.nixlore.dev>
In-Reply-To: <119005.rc611030587@nixpkgs.nixlore.dev>
References: <119005@nixpkgs.nixlore.dev> <119005.rc611030587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119005#discussion_r611147300
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
> @@ -2,21 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tcpdump";
> -  version = "4.9.3";
> +  version = "4.9.99";

4.99.0 is as far as I can tell. It has a [proper tag in their repo](https://github.com/the-tcpdump-group/tcpdump/releases/tag/tcpdump-4.99.0). [Debian Testing](https://packages.debian.org/bullseye/tcpdump), [Fedora 32 and Fedora 33](https://src.fedoraproject.org/rpms/tcpdump) are all using the v4.99.0 so it should be stable enough for nixpkgs. :)
