From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Mon, 29 Aug 2022 09:43:30 +0000
Message-ID: <185118.rc957103026@nixpkgs.nixlore.dev>
In-Reply-To: <185118.patch.dec78712ca04@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.patch.dec78712ca04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r957103026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pytestCheckHook
> +, beautifulsoup4
> +, six }:
> +buildPythonPackage rec {

```suggestion
, six
}:

buildPythonPackage rec {
```
