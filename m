From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tty-share: init at 2.0.0
Date: Fri, 18 Dec 2020 09:58:43 +0000
Message-ID: <98558.rc545725322@nixpkgs.nixlore.dev>
In-Reply-To: <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
References: <98558@nixpkgs.nixlore.dev> <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98558#discussion_r545725322
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tty-share/default.nix b/pkgs/applications/misc/tty-share/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoPackage, fetchgit }:
> +
> +buildGoPackage rec {
> +  name = "tty-share";
> +  version = "0.6.2";
> +
> +  src = fetchgit {

```suggestion
  src = fetchFromGitHub {
```
