From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 13:10:20 +0000
Message-ID: <96029.rc475217749@nixpkgs.nixlore.dev>
In-Reply-To: <96029.rc475193758@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.rc475193758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475217749
X-GitHub-Login: oyren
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

By the way, I tried to record the url per wireshark. In which I installed the package via AUR, but the url `http://www.styluslabs.com/write/write300.tar.gz` is also accessed here. So I would assume that `%.r*` cuts the `.r365` and there is no possibility to access a special revision via the website.
But I am not sure, the last time I used Wireshark was years ago.
