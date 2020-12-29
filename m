From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.pdlib: init at 1.0.2
Date: Tue, 29 Dec 2020 00:40:19 +0000
Message-ID: <107855.rc549529045@nixpkgs.nixlore.dev>
In-Reply-To: <107855.patch.b5707ce9c0a2@nixpkgs.nixlore.dev>
References: <107855@nixpkgs.nixlore.dev> <107855.patch.b5707ce9c0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107855#discussion_r549529045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pdlib/default.nix b/pkgs/development/php-packages/pdlib/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPecl, lib, pkgs }:
> +let
> +  pname = "pdlib";
> +  version = "1.0.2";
> +in
> +buildPecl {
> +  inherit pname version;

```suggestion

buildPecl {
  pname = "pdlib";
  version = "1.0.2";
```
