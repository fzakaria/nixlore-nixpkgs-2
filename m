From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unify: init at 0.5
Date: Wed, 21 Apr 2021 16:42:54 +0000
Message-ID: <120085.rc617713811@nixpkgs.nixlore.dev>
In-Reply-To: <120085.patch.ff06494b48f2@nixpkgs.nixlore.dev>
References: <120085@nixpkgs.nixlore.dev> <120085.patch.ff06494b48f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120085#discussion_r617713811
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/untokenize/default.nix b/pkgs/development/python-modules/untokenize/default.nix
> @@ -0,0 +1,16 @@
> +{ lib, buildPythonPackage, fetchPypi }:

Same as above.

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
}:
```
