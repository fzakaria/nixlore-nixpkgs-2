From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Mon, 23 Nov 2020 17:02:21 +0000
Message-ID: <104684.c732293352@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#issuecomment-732293352
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for all your work on this!
> When I try to use this to update kde-frameworks to 5.76:
>
> ```
> ./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/kde-frameworks/
> ```
>
> it eventually fails with:
>
> ```
> Saving to: ‘attica-5.76.0.tar.xz.mirrorlist’
> 
> attica-5.76.0.tar.xz.mirrorlist                    [ <=>                                                                                               ]  26.89K  --.-KB/s    in 0.08s   
> 
> 2020-11-23 16:50:48 (357 KB/s) - ‘attica-5.76.0.tar.xz.mirrorlist’ saved [27537]
> 
> --2020-11-23 16:50:48--  https://download.kde.org/stable/frameworks/5.76/kxmlrpcclient-5.76.0.tar.xz.mirrorlist
> Resolving download.kde.org (download.kde.org)... 168.119.32.158, 2a01:4f8:242:1ed5::3
> Connecting to download.kde.org (download.kde.org)|168.119.32.158|:443... connected.
> HTTP request sent, awaiting response... 404 Not Found
> 2020-11-23 16:50:48 ERROR 404: Not Found.
> ```
>

Thanks! Will take a look at this.
