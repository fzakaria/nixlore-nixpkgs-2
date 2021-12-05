From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 05:00:59 +0000
Message-ID: <136107.rc762510990@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.f70aa3277022@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.f70aa3277022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/fix-static-build.patch b/pkgs/os-specific/linux/libselinux/fix-static-build.patch
> @@ -0,0 +1,105 @@
> [...]
> +--- a/src/Makefile	2019-11-28 13:46:48.000000000 +0100
> ++++ b/src/Makefile	2021-08-21 20:18:42.554513955 +0200
> +@@ -32,7 +32,7 @@
> + endif
> + 
> + LIBA=libselinux.a 
> +-TARGET=libselinux.so
> ++# TARGET=libselinux.so

```suggestion
```

When rebasing this patch in the future it will be easier when the line is just deleted.
