From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Wed, 13 Oct 2021 15:24:18 +0000
Message-ID: <141515.rc728185931@nixpkgs.nixlore.dev>
In-Reply-To: <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r728185931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, python3 }:
> +
> +buildPythonPackage rec {
> +  pname = "future_typing";

```suggestion
  pname = "future-typing";
```

We normalize names according to PEP503. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
