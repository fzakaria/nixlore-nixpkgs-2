From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 11:38:31 +0000
Message-ID: <135607.rc695667413@nixpkgs.nixlore.dev>
In-Reply-To: <135607.patch.e559b4ee74a1@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev> <135607.patch.e559b4ee74a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#discussion_r695667413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
> @@ -51,24 +81,17 @@ buildPythonPackage rec {
>          ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),

The above substituteInPlace can be combined.
