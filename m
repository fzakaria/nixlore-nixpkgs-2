From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pycairo: init at 1.18.2
Date: Mon, 12 Apr 2021 10:21:56 +0000
Message-ID: <119185.rc611506141@nixpkgs.nixlore.dev>
In-Reply-To: <119185.rc611289178@nixpkgs.nixlore.dev>
References: <119185@nixpkgs.nixlore.dev> <119185.rc611289178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119185#discussion_r611506141
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/1.18.nix b/pkgs/development/python-modules/pycairo/1.18.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    "-Dpython=${python.interpreter}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python 2/3 bindings for cairo";

yes, but it is not available for python 3 for end-users of nix?
