From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coapthon3: init at 1.0.1
Date: Mon, 23 Nov 2020 10:29:38 +0000
Message-ID: <104528.rc528603154@nixpkgs.nixlore.dev>
In-Reply-To: <104528.rc528524400@nixpkgs.nixlore.dev>
References: <104528@nixpkgs.nixlore.dev> <104528.rc528524400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104528#discussion_r528603154
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, pythonPackages }:
> +
> +pythonPackages.buildPythonPackage (with pythonPackages; rec {

Done. I did the same with `fetchPypi` and `buildPythonPackages`. Also removed the `)`.
