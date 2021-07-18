From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-futures: init at 1.0.0
Date: Sun, 18 Jul 2021 10:22:30 +0000
Message-ID: <130535.rc671819407@nixpkgs.nixlore.dev>
In-Reply-To: <130535.patch.4c156c005497@nixpkgs.nixlore.dev>
References: <130535@nixpkgs.nixlore.dev> <130535.patch.4c156c005497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130535#discussion_r671819407
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, requests, lib, pythonOlder }:

`pythonOlder` does not seem used

```suggestion
{ buildPythonPackage, fetchPypi, requests, lib }:
```
