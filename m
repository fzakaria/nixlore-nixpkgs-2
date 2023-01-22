From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 02:39:14 +0000
Message-ID: <212032.rc1083381758@nixpkgs.nixlore.dev>
In-Reply-To: <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083381758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
> @@ -1,37 +1,57 @@
> [...]
> +@@ -300,7 +300,8 @@ if introspection.allowed()
>         girtargets,
>         fwupd_gir[0],
>       ],
> --    install: true
> -+    install: true,
> +     install: false
>  +    install_dir_typelib: bindir / '..' / 'lib' / 'girepository-1.0',

This should not be needed when it is not installed.
