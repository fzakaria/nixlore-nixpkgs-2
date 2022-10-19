From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Add support for `-display dbus` on Linux
Date: Wed, 19 Oct 2022 20:35:41 +0000
Message-ID: <196314.rc999910201@nixpkgs.nixlore.dev>
In-Reply-To: <196314.rc996526377@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev> <196314.rc996526377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314#discussion_r999910201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -27,6 +27,7 @@
>  , tpmSupport ? true
>  , uringSupport ? stdenv.isLinux, liburing
>  , canokeySupport ? false, canokey-qemu
> +, dbusDisplaySupport ? stdenv.isLinux

How about we leave it to linux for now and someone else can fix it for darwin later?
