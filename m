From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Tue, 16 Feb 2021 22:02:05 +0000
Message-ID: <110536.rc577169470@nixpkgs.nixlore.dev>
In-Reply-To: <110536.patch.4e25a98d4ec0@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev> <110536.patch.4e25a98d4ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#discussion_r577169470
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
> @@ -1 +1 @@
> -WGET_ARGS=( https://download.kde.org/stable/frameworks/5.76/ -A '*.tar.xz' )
> +WGET_ARGS=( https://download.kde.org/stable/frameworks/5.78/ -A '*.tar.xz' )

Frameworks 5.79.0 was [just released](https://kde.org/announcements/frameworks/5/5.79.0/) and for kdnssd and syntax-highlighting a 5.79.1 release did follow immediately with hotfixes.
