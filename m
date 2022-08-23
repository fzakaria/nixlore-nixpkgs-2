From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-msrplib: init at 0.20.1
Date: Tue, 23 Aug 2022 13:00:17 +0000
Message-ID: <188018.rc952595164@nixpkgs.nixlore.dev>
In-Reply-To: <188018.patch.daa501d061e7@nixpkgs.nixlore.dev>
References: <188018@nixpkgs.nixlore.dev> <188018.patch.daa501d061e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188018#discussion_r952595164
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, python3-eventlib
> +, python3-gnutls
> +, twisted
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python3-msrplib";
> +  version = "0.20.1";

The latest tag is [0.21.0](https://github.com/AGProjects/python3-msrplib/releases/tag/0.21.0).
