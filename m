From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Thu, 14 Jan 2021 19:48:04 +0000
Message-ID: <109296.rc557653558@nixpkgs.nixlore.dev>
In-Reply-To: <109296.rc557631696@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev> <109296.rc557631696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#discussion_r557653558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
> @@ -1,28 +1,40 @@
> [...]
> +, audit
> +, libgcrypt ? null
> +, libsodium ? null
>  }:
>  
> -with stdenv.lib;
> -
>  assert libgcrypt != null -> libsodium == null;

If it is either library then it is fine to use this.
