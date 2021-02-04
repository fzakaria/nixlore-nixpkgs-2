From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyshark: init at 0.4.2.11
Date: Thu, 04 Feb 2021 02:10:23 +0000
Message-ID: <111729.rc569892486@nixpkgs.nixlore.dev>
In-Reply-To: <111729.rc569319070@nixpkgs.nixlore.dev>
References: <111729@nixpkgs.nixlore.dev> <111729.rc569319070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111729#discussion_r569892486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    py
> +    lxml
> +  ];
> +
> +  checkInputs = [
> +    pytest

Then please fetch the source from Git instead. We really want to have tests where possible in pythonPackages.
