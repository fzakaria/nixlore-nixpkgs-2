From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tty-share: init at 2.0.0
Date: Sat, 19 Dec 2020 09:52:47 +0000
Message-ID: <98558.rc546218566@nixpkgs.nixlore.dev>
In-Reply-To: <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
References: <98558@nixpkgs.nixlore.dev> <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98558#discussion_r546218566
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tty-share/default.nix b/pkgs/applications/misc/tty-share/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchgit }:
> +
> +# Upstream has a `./vendor` directory with all deps which we rely upon.
> +buildGoPackage rec {
> +  name = "tty-share";

`name` is differed automatically

```suggestion
  pname = "tty-share";
```
