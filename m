From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Mon, 19 Apr 2021 23:08:16 +0000
Message-ID: <119892.rc616234498@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r616234498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy3k, requests, tornado }:

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, isPy3k
, requests
, tornado
}:
```

One per line is preferred, since it makes diffs easier to follow.
