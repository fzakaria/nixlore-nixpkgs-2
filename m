From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Mon, 23 Nov 2020 17:01:41 +0000
Message-ID: <104684.rc528858560@nixpkgs.nixlore.dev>
In-Reply-To: <104684.rc528855331@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev> <104684.rc528855331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#discussion_r528858560
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
> @@ -14,19 +14,48 @@ fi
> [...]
> +# for QT:
> +#  > wget will "traverse" *.mirrorlist files to find *.sha256 files
> +# Keep *.sig files and *.sha256 files only
> +
> +# Delete *.mirrorlist (they were only needed to find *.sha256 files)
>  find -type f -name '*.mirrorlist' -delete
>  
> +#read -p "See current files in $(pwd)"

yes - can be removed.
