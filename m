From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 19 Jun 2023 03:07:00 +0000
Message-ID: <238357.rc1233477060@nixpkgs.nixlore.dev>
In-Reply-To: <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1233477060
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -4,6 +4,7 @@
>  , hostPlatform
>  , fetchurl
>  , checkMeta
> +, make-minimal-bootstrap-sources
>  }:
>  
>  lib.makeScope

Add `make-minimal-bootstrap-sources` to the scope inputs here so it doesn't need to be manually passed through?
