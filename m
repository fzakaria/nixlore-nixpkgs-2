From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Fri, 15 Jan 2021 10:00:28 +0000
Message-ID: <109296.rc558170653@nixpkgs.nixlore.dev>
In-Reply-To: <109296.rc557631642@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev> <109296.rc557631642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#discussion_r558170653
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

Ah ok, awesome. Informative as always! :)
