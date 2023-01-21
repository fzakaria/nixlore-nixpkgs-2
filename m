From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Sat, 21 Jan 2023 21:59:41 +0000
Message-ID: <210824.rc1083340328@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#discussion_r1083340328
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/2.0-sysconfdir_install.patch b/pkgs/development/libraries/gtk/patches/2.0-sysconfdir_install.patch
> @@ -0,0 +1,470 @@
> +diff --git a/build/win32/vs10/gtk+.sln b/build/win32/vs10/gtk+.sln
> +index 57cba1d8b2..8224d0b9a7 100644
> +--- a/build/win32/vs10/gtk+.sln

Why is this file even being patched?
