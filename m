From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 14:43:22 +0000
Message-ID: <96029.rc475227850@nixpkgs.nixlore.dev>
In-Reply-To: <96029.rc475193758@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.rc475193758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475227850
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -23,7 +23,7 @@ mkDerivation rec {
>  
>    src = fetchurl {
>      url = "http://www.styluslabs.com/write/write${version}.tar.gz";
> -    sha256 = "1kg4qqxgg7iyxl13hkbl3j27dykra56dj67hbv0392mwdcgavihq";
> +    sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";

Indeed. Sorry, I read the URL to quickly. You could try to ask upstream if they want to keep tarballs for revisions, because with the current setup the hash will probably change regularly.
