From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 23.6.6 -> 23.7.1
Date: Thu, 13 Jul 2023 05:08:40 +0000
Message-ID: <243123.rc1261990436@nixpkgs.nixlore.dev>
In-Reply-To: <243123.rc1261715619@nixpkgs.nixlore.dev>
References: <243123@nixpkgs.nixlore.dev> <243123.rc1261715619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243123#discussion_r1261990436
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -19,14 +19,14 @@
> [...]
>    inherit pname appname version;
>  
>    src = fetchurl {
> -    url = "https://download.tuxfamily.org/${pname}/src/${pname}-${version}.tar.xz";
> -    hash = "sha256-UXEnoe8TovzghKtEXDis5Gk93oDEyJhhNXMnGaK5VXI=";
> +    url = "https://github.com/pbek/QOwnNotes/releases/download/v${version}/qownnotes-${version}.tar.xz";
> +    hash = "sha256-xrt9xeBANcrTf84YR8jLDZkoTAQ4SXrlGsVJPXCefqw=";
>    };

Yes, the package I am downloading is specially prepared. Things are copied around, removed, binary translations generated, submodules checked out, things set in header files. This is the official source package all other packaging system, like snap, flatpack, Ubuntu Launchpad ppa, aur, gentoo rebuild,... Are using.
