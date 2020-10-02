From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 07:48:41 +0000
Message-ID: <99319.rc498665219@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498665219
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  pname = "msglint-1.04";

If using both `pname` and `version`, the version number within the `pname` can be omitted.

```suggestion
  pname = "msglint";
```
