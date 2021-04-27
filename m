From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Tue, 27 Apr 2021 12:43:32 +0000
Message-ID: <120699.rc621171164@nixpkgs.nixlore.dev>
In-Reply-To: <120699.patch.52248df095bd@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.patch.52248df095bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r621171164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
> @@ -0,0 +1,43 @@
> +{ buildPecl, lib, php, fetchFromGitHub, pcre' }:
> +let
> +  pname = "snuffleupagus";
> +  version = "0.7.0";
> +in
> +buildPecl {
> +  inherit pname version;

```suggestion

buildPecl rec {
  pname = "snuffleupagus";
  version = "0.7.0";
```
