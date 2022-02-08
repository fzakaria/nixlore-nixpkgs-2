From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 1.5 -> 2.0.2
Date: Tue, 08 Feb 2022 22:33:36 +0000
Message-ID: <158706.rc802115735@nixpkgs.nixlore.dev>
In-Reply-To: <158706.rc802046263@nixpkgs.nixlore.dev>
References: <158706@nixpkgs.nixlore.dev> <158706.rc802046263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158706#discussion_r802115735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -1,76 +1,82 @@
> [...]
> -    sha256 = "0x1kafhlgyi65l4w67c24r8mpvasg3q3c4wlgnjc9sxvp6ki7xbn";
> +    sha256 = "sha256-3/v+MK7Zzn2tnUOe5cW35I5nJ+EsMUaqzTr25EloJ/k=";
>    };
>  
>    patches = [
> -    # Fix dependency resolution
> -    ./dependency-resolution.patch
> +    ./remove_meson_postinstall.patch

It would do `glib-compile-schemas` for us.
