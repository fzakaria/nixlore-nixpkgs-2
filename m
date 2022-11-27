From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mythtv: 31.0 -> 32.0
Date: Sun, 27 Nov 2022 20:46:45 +0000
Message-ID: <203145.rc1033007371@nixpkgs.nixlore.dev>
In-Reply-To: <203145.patch.19b68139ce69@nixpkgs.nixlore.dev>
References: <203145@nixpkgs.nixlore.dev> <203145.patch.19b68139ce69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203145#discussion_r1033007371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mythtv/dont-source-os-release.patch b/pkgs/applications/video/mythtv/dont-source-os-release.patch
> @@ -0,0 +1,15 @@
> [...]
> + fi
> + 
> +-if [ $target_os = "linux" ] ; then
> +-    . /etc/os-release
> +-fi
> ++# if [ $target_os = "linux" ] ; then
> ++#     . /etc/os-release
> ++# fi

This should just be removed instead of commented out
