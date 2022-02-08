From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/plasma5: 5.23.5 -> 5.24.0
Date: Tue, 08 Feb 2022 23:53:13 +0000
Message-ID: <158716.rc802156518@nixpkgs.nixlore.dev>
In-Reply-To: <158716.patch.d38a799ff87d@nixpkgs.nixlore.dev>
References: <158716@nixpkgs.nixlore.dev> <158716.patch.d38a799ff87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158716#discussion_r802156518
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
> @@ -1 +1 @@
> -WGET_ARGS=( https://download.kde.org/stable/plasma/5.23.5/ -A '*.tar.xz' )
> +WGET_ARGS=( https://download.kde.org/unstable/plasma/5.24.0/ -A '*.tar.xz' )

I see I'm not the only one who forgot to change the path back to "stable"
