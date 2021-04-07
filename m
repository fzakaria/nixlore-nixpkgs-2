From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.15.1
Date: Wed, 07 Apr 2021 21:27:51 +0000
Message-ID: <118744.rc609081099@nixpkgs.nixlore.dev>
In-Reply-To: <118744.patch.bb2d32cab8ed@nixpkgs.nixlore.dev>
References: <118744@nixpkgs.nixlore.dev> <118744.patch.bb2d32cab8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118744#discussion_r609081099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, zlib
> +}:
> +let
> +  version = "0.15.0";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "rnp";
> +  inherit version;

```suggestion
  version = "0.15.0";
```
