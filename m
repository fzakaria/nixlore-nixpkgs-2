From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Fri, 27 Aug 2021 01:58:46 +0000
Message-ID: <135832.rc697098514@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r697098514
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
> @@ -15,13 +15,13 @@
>  
>  buildPythonPackage rec {
>    pname = "pylint";
> -  version = "2.7.4";
> +  version = "2.10.2";

The tests are no longer packaged on PyPi as of 2.8.0: https://github.com/PyCQA/pylint/blob/eeb4156e4a27883bf7447726e764f8f404062e67/ChangeLog#L620

In my own PR I switched to GitHub from PyPi: https://github.com/NixOS/nixpkgs/pull/135502/commits/55af2c96bf9a2c34eb78ed1d313f0b803daacf11
