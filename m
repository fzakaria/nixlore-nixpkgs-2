From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unify: init at 0.5
Date: Wed, 21 Apr 2021 16:37:36 +0000
Message-ID: <120085.rc617710245@nixpkgs.nixlore.dev>
In-Reply-To: <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
References: <120085@nixpkgs.nixlore.dev> <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120085#discussion_r617710245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unify/default.nix b/pkgs/development/python-modules/unify/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, untokenize }:

Expand this to one input per line, this makes diffing and merging easier.

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, untokenize
}:
```
