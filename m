From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: fix and update to latest master
Date: Wed, 14 Jun 2023 12:37:41 +0000
Message-ID: <197545.rc1229546016@nixpkgs.nixlore.dev>
In-Reply-To: <197545.rc1083434545@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev> <197545.rc1083434545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545#discussion_r1229546016
X-GitHub-Login: SuperSandro2000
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

No, for python-packages that is correct
