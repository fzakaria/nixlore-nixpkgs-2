From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: fix build with glib-2.68 dependency
Date: Thu, 13 May 2021 18:35:09 +0000
Message-ID: <122874.rc632019586@nixpkgs.nixlore.dev>
In-Reply-To: <122874@nixpkgs.nixlore.dev>
References: <122874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122874#discussion_r632019586
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/glib-fix.patch b/pkgs/applications/science/astronomy/siril/glib-fix.patch
> @@ -0,0 +1,21 @@
> +diff --git a/src/core/exif.cpp b/src/core/exif.cpp

Drop this file then
