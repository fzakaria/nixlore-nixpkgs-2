From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 4.8.0
Date: Thu, 04 May 2023 14:07:30 +0000
Message-ID: <229529.rc1185074782@nixpkgs.nixlore.dev>
In-Reply-To: <229529.patch.f62d933ea5fb@nixpkgs.nixlore.dev>
References: <229529@nixpkgs.nixlore.dev> <229529.patch.f62d933ea5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229529#discussion_r1185074782
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, fetchFromGitHub, python3Packages }:
> +
> +with python3Packages; buildPythonPackage rec {

```suggestion python3Packages.buildPythonPackage rec {
```
