From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Thu, 18 Nov 2021 17:25:02 +0000
Message-ID: <146430.rc752466113@nixpkgs.nixlore.dev>
In-Reply-To: <146430.patch.ca7a71747d19@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.patch.ca7a71747d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r752466113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hglib/default.nix b/pkgs/development/python-modules/python-hglib/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "python-hglib";
> +  # https://bugzilla.mozilla.org/show_bug.cgi?id=1741686
> +  version = "2.6.1";

Please package the latest working version if we only need to patch the
