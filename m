From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] repseek: init at 9Sep2014
Date: Tue, 30 Nov 2021 16:10:36 +0000
Message-ID: <148017.rc759435493@nixpkgs.nixlore.dev>
In-Reply-To: <148017.patch.4e4743cba672@nixpkgs.nixlore.dev>
References: <148017@nixpkgs.nixlore.dev> <148017.patch.4e4743cba672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148017#discussion_r759435493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/repseek/default.nix b/pkgs/applications/science/biology/repseek/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "repseek-${version}";
> +  version = "9Sep2014";

```suggestion
  pname = "repseek";
  version = "9Sep2014";
```
