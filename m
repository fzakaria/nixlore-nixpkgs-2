From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Wed, 14 Jun 2023 13:22:34 +0000
Message-ID: <197545.rc1229614445@nixpkgs.nixlore.dev>
In-Reply-To: <197545.rc1083434545@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.rc1083434545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1229614445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,27 +1,43 @@
> [...]
> +, gtk3
> +, harfbuzz
> +, libsecret
> +, libsoup
> +, pango
>  }:
> -
>  buildPythonPackage rec {

This is not a Python package as far as I can tell, though. It might have been missed when we moved apps out of `python-modules/` directory.
