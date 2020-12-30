From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: license update agpl3 -> agpl3Only
Date: Wed, 30 Dec 2020 23:16:42 +0000
Message-ID: <107994.rc550353465@nixpkgs.nixlore.dev>
In-Reply-To: <107994.rc550337515@nixpkgs.nixlore.dev>
References: <107994@nixpkgs.nixlore.dev> <107994.rc550337515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107994#discussion_r550353465
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -46,7 +46,7 @@ in stdenv.mkDerivation rec {
>      description =
>        "An ebook reader application supporting PDF, DjVu, EPUB, FB2 and many more formats, running on Cervantes, Kindle, Kobo, PocketBook and Android devices";
>      platforms = intersectLists platforms.x86_64 platforms.linux;
> -    license = licenses.agpl3;
> +    license = licenses.agpl3Only;

Looking at this file it seems only fonts and external programs use other licenses, KOreader itself is agpl3Only.
