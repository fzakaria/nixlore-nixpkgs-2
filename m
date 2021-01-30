From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] newsflash: 1.1.1 -> 1.2.2
Date: Sat, 30 Jan 2021 23:10:25 +0000
Message-ID: <111336.rc567334248@nixpkgs.nixlore.dev>
In-Reply-To: <111336.patch.1196443fb231@nixpkgs.nixlore.dev>
References: <111336@nixpkgs.nixlore.dev> <111336.patch.1196443fb231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111336#discussion_r567334248
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -19,23 +19,22 @@
> [...]
>  
>    patches = [
>      ./no-post-install.patch
>    ];
>  
>    postPatch = ''
> -    chmod +x build-aux/cargo.sh
>      patchShebangs .

it is correct, that the `chmod` is no longer needed
have you tested if removing the `patchShebangs` does work?
consider: https://gitlab.com/news-flash/news_flash_gtk/-/merge_requests/40
