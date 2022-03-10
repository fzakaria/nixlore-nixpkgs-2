From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copyDesktopItems: Use bin output
Date: Thu, 10 Mar 2022 14:02:29 +0000
Message-ID: <163516.rc823749471@nixpkgs.nixlore.dev>
In-Reply-To: <163516.rc823688696@nixpkgs.nixlore.dev>
References: <163516@nixpkgs.nixlore.dev> <163516.rc823688696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163516#discussion_r823749471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/copy-desktop-items.sh b/pkgs/build-support/setup-hooks/copy-desktop-items.sh
> @@ -22,21 +22,21 @@
>  postInstallHooks+=(copyDesktopItems)
>  
>  copyDesktopItems() {
> -    if [ "${dontCopyDesktopItems-}" = 1 ]; then return; fi
> +  if [ "${dontCopyDesktopItems-}" = 1 ]; then return; fi

I don't think we have a line limit other than not-way-to-long.
