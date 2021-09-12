From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adjusttext: init at 0.7.3
Date: Sun, 12 Sep 2021 18:06:55 +0000
Message-ID: <137462.rc706872890@nixpkgs.nixlore.dev>
In-Reply-To: <137462.rc706805049@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev> <137462.rc706805049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462#discussion_r706872890
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adjustText/default.nix b/pkgs/development/python-modules/adjustText/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, numpy
> +, matplotlib
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "adjustText";

Unfortunately this is how the package is named on pypi. I agree it sucks but at the same time I think we should maintain consistency with pypi naming so that users will have the same experience as with pip install.
