From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdftoipe: init at 7.2.24.1
Date: Sat, 16 Oct 2021 13:39:15 +0000
Message-ID: <141878.rc730264883@nixpkgs.nixlore.dev>
In-Reply-To: <141878.rc730263432@nixpkgs.nixlore.dev>
References: <141878@nixpkgs.nixlore.dev> <141878.rc730263432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141878#discussion_r730264883
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdftoipe/default.nix b/pkgs/tools/graphics/pdftoipe/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pkg-config
> +, poppler
> +}:
> +
> +let
> +  pname = "pdftoipe";
> +  version = "7.2.24.1";
> +  revision = "v${version}";

Hm yeah, since I'm using the `revision` elsewhere the version also needed to be in a variable. But I guess it does add some complexity, so I'll remove it.
