From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 01:06:55 +0000
Message-ID: <94686.rc465413246@nixpkgs.nixlore.dev>
In-Reply-To: <94686.rc465376074@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.rc465376074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465413246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, xvfb_run
> +, gobject-introspection
> +, gtk3
> +}:
> +
> +buildPythonPackage rec {
> +  version = "3.0.1";
> +  pname = "liblarch";

effectively the same thing :)
