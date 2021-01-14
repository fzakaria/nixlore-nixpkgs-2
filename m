From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Thu, 14 Jan 2021 20:29:16 +0000
Message-ID: <109296.rc557679337@nixpkgs.nixlore.dev>
In-Reply-To: <109296.rc557631642@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev> <109296.rc557631642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#discussion_r557679337
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -1,28 +1,40 @@
> [...]
> +, libcap_ng
> +, libqb
> +, libseccomp
> +, polkit
> +, protobuf
> +, audit
> +, libgcrypt ? null
> +, libsodium ? null

Out of interest what's the reason for this change? `? null` seems pretty common for optional dependencies across nixpkgs

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/polybar/default.nix#L6-L14
