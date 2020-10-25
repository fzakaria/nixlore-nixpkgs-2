From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: pythonPackages.zigpy-znp: init at 0.2.2; pythonPackages.zigpy: 0.22.2 -> 0.26.0; pythonPackages.zigpy-cc: 0.5.1 -> 0.5.2; pythonPackages.zigpy-xbee: 0.12.1 -> 0.13.0; pythonPackages.zigpy-zigate: 0.6.1 -> 0.6.2
Date: Sun, 25 Oct 2020 03:11:48 +0000
Message-ID: <101557.rc511540372@nixpkgs.nixlore.dev>
In-Reply-To: <101557.rc511527866@nixpkgs.nixlore.dev>
References: <101557@nixpkgs.nixlore.dev> <101557.rc511527866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101557#discussion_r511540372
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, buildPythonPackage, fetchPypi
> +{ python, stdenv, buildPythonPackage, fetchPypi

I was trying to add testing, but Pypi tarballs don't have the tests, and I just forgot to remove that afterwards, it's fixed now.
