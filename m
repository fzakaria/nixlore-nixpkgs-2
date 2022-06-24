From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnotify: init at unstable-2022-02-18
Date: Fri, 24 Jun 2022 14:40:26 +0000
Message-ID: <178814.rc906131825@nixpkgs.nixlore.dev>
In-Reply-To: <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
References: <178814@nixpkgs.nixlore.dev> <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178814#discussion_r906131825
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xnotify/default.nix b/pkgs/tools/X11/xnotify/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, imlib2
> +, xorg
> +, conf ? null
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xnotify";
> +  version = "0.8.1";

Following an existing PR https://github.com/NixOS/nixpkgs/pull/151892 (months old), it might make more sense to init at an untagged commit since 0.8.1 is from Dec 2020.
