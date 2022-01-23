From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libagent: 0.14.1 -> 0.14.4
Date: Sun, 23 Jan 2022 03:52:27 +0000
Message-ID: <154780.rc790217453@nixpkgs.nixlore.dev>
In-Reply-To: <154780.patch.d7a3b7efd498@nixpkgs.nixlore.dev>
References: <154780@nixpkgs.nixlore.dev> <154780.patch.d7a3b7efd498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154780#discussion_r790217453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
> @@ -1,22 +1,22 @@
>  { lib, fetchFromGitHub, buildPythonPackage, ed25519, ecdsa , semver, mnemonic,
>    unidecode, mock, pytest , backports-shutil-which, configargparse,

```suggestion
{ lib, fetchFromGitHub, buildPythonPackage, ed25519, ecdsa , semver, mnemonic
, unidecode, mock, pytest , backports-shutil-which, configargparse
```
