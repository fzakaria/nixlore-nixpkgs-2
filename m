From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Add support for `-display dbus` on Linux
Date: Sun, 16 Oct 2022 23:41:58 +0000
Message-ID: <196314.rc996526377@nixpkgs.nixlore.dev>
In-Reply-To: <196314.patch.0f4950f38c41@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev> <196314.patch.0f4950f38c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314#discussion_r996526377
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -27,6 +27,7 @@
>  , tpmSupport ? true
>  , uringSupport ? stdenv.isLinux, liburing
>  , canokeySupport ? false, canokey-qemu
> +, dbusDisplaySupport ? stdenv.isLinux

Why only on Linux?
