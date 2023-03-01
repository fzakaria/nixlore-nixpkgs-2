From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2021-10-18 -> unstable-2023-02-22
Date: Wed, 01 Mar 2023 12:24:59 +0000
Message-ID: <217728.rc1121638407@nixpkgs.nixlore.dev>
In-Reply-To: <217728.rc1120996906@nixpkgs.nixlore.dev>
References: <217728@nixpkgs.nixlore.dev> <217728.rc1120996906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217728#discussion_r1121638407
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,95 +1,93 @@
> [...]
> -    "--enable-drm"
> -    "--enable-gtk"
> -    "--enable-pango"
> -    "--enable-systemd-integration"
> -    "--enable-tracing"
> -    "--localstatedir=/var"
> +  mesonFlags = [
>      "--sysconfdir=/etc"

(Also I did originally start by building off the patch to fix more meson logic, but it would have been either quite a lot just to get the compile definitions to come out as we need or I would have had to straight up add new options to allow overriding them separately from the logic -- but I'm not opposed to someone fixing that up and submitting it upstream)
