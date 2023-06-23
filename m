From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Fri, 23 Jun 2023 10:17:22 +0000
Message-ID: <238357.rc1239644127@nixpkgs.nixlore.dev>
In-Reply-To: <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.patch.c8080b06a945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1239644127
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -1,9 +1,13 @@
>  { lib
>  , newScope
> +, make-minimal-bootstrap-sources

This is in scope and not needed to be passed through
