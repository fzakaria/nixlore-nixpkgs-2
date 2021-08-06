From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Fri, 06 Aug 2021 08:03:04 +0000
Message-ID: <132819.rc684032662@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.667abc6bdfbb@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.667abc6bdfbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r684032662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
> @@ -0,0 +1,26 @@
> +--- a/meson.build	2020-09-14 20:27:52.539520481 +0200
> ++++ b/meson.build	2020-09-14 20:27:59.023657234 +0200
> +@@ -21,7 +21,7 @@
> + gio_dep = dependency('gio-2.0')
> + gio_unix_dep = dependency('gio-unix-2.0')
> + gtk_dep = dependency('gtk+-3.0', version : '>=3.20.10')
> +-handy_dep = dependency('libhandy-1')
> ++#handy_dep = dependency('libglade-handy')

```suggestion
```
