From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Thu, 27 Apr 2023 15:01:23 +0000
Message-ID: <228506.rc1179299736@nixpkgs.nixlore.dev>
In-Reply-To: <228506.rc1179297329@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev> <228506.rc1179297329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#discussion_r1179299736
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchurl, xorg, libsForQt5, wrapQtAppsHook, python3 }:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "lenovo-legion-app";
> +  version = "main2023-04-02-16-53-51";

This is the name of the tag, but removing `main` seems reasonable.
