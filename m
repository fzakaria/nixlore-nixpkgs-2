From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onscripter-en: 20110930 -> 20171218
Date: Thu, 21 Jan 2021 03:13:19 +0000
Message-ID: <110246.rc561540887@nixpkgs.nixlore.dev>
In-Reply-To: <110246.rc561437769@nixpkgs.nixlore.dev>
References: <110246@nixpkgs.nixlore.dev> <110246.rc561437769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110246#discussion_r561540887
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/onscripter-en/default.nix b/pkgs/games/onscripter-en/default.nix
> @@ -4,12 +4,12 @@
> [...]
> -  name = "onscripter-en-20110930";
> +  name = "onscripter-en-20171218";
>  
>    src = fetchurl {
>      # The website is not available now.
> -    url = "https://www.dropbox.com/s/ag21owy9poyr2oy/onscripter-en-20110930-src.tar.bz2";
> -    sha256 = "1kzm6d894c0ihgkwhd03x3kaqqz0sb6kf0r86xrrz12y309zfam6";
> +    url = "https://www.dropbox.com/s/ag21owy9poyr2oy/onscripter-en-20171218-src.tar.bz2";

TIL.

BTW, I was looking at the provided link, this is the "up-to-date" fork: https://github.com/superzazu/onscripter-en

Seems to be a macOS only fork, so it doesn't make sense to change the receipt to point to the new link either.
