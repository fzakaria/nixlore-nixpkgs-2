From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ds: init at 1.3.0
Date: Thu, 15 Apr 2021 01:44:49 +0000
Message-ID: <119489.rc613700817@nixpkgs.nixlore.dev>
In-Reply-To: <119489.patch.68d629d82922@nixpkgs.nixlore.dev>
References: <119489@nixpkgs.nixlore.dev> <119489.patch.68d629d82922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119489#discussion_r613700817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ds/default.nix b/pkgs/development/php-packages/ds/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPecl, fetchFromGitHub, php, lib, pcre2 }:
> +let
> +  pname = "ds";
> +  version = "1.3.0";
> +in php.buildPecl rec {
> +  inherit pname version;

```suggestion

php.buildPecl rec {
  pname = "ds";
  version = "1.3.0";
```
