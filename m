From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Thu, 04 Aug 2022 19:36:55 +0000
Message-ID: <185090.rc938182845@nixpkgs.nixlore.dev>
In-Reply-To: <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.patch.5094590ad5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r938182845
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,35 @@
> +{ buildPythonPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, flask
> +, lib
> +}:

We usually put `lib` first, and I've ordered the rest in the order that they're used in the derivation.

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, fetchpatch
, flask
}:
```
