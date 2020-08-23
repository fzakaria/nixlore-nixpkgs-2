From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 12:52:44 +0000
Message-ID: <96029.rc475216028@nixpkgs.nixlore.dev>
In-Reply-To: <96029.rc475193758@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.rc475193758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475216028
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

@danieldk Can you help me here, I'm not very familiar with AUR and can't find the url for a specific revision.

www.styluslabs.com/write/write300.r365.tar.gz doesn't work and unfortunately I don't know what the `%.r*` at `http://www.styluslabs.com/write/write${pkgver%.r*}.tar.gz` means.
