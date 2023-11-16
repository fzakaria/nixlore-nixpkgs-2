From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python3Packages.glueviz: init at 1.14.1
Date: Thu, 16 Nov 2023 20:40:23 +0000
Message-ID: <208665.rc1396307074@nixpkgs.nixlore.dev>
In-Reply-To: <208665.patch.c7a324364e7d@nixpkgs.nixlore.dev>
References: <208665@nixpkgs.nixlore.dev> <208665.patch.c7a324364e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208665#discussion_r1396307074
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fast-histogram/default.nix b/pkgs/development/python-modules/fast-histogram/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, buildPythonPackage
> +, pytestCheckHook
> +, fetchFromGitHub
> +, pythonOlder

```suggestion
, pythonOlder
, python
```

Sorry, `nixpkgs-hammer` erroneously flagged this as unused
