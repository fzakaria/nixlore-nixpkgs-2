From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.9.3 -> 4.99.0
Date: Sat, 10 Apr 2021 10:59:57 +0000
Message-ID: <119005.rc611030587@nixpkgs.nixlore.dev>
In-Reply-To: <119005.patch.da55ee488f73@nixpkgs.nixlore.dev>
References: <119005@nixpkgs.nixlore.dev> <119005.patch.da55ee488f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119005#discussion_r611030587
X-GitHub-Login: vcunat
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

Well, that doesn't sound like a stable release.  Any evidence that it's suitable for nixpkgs master?
