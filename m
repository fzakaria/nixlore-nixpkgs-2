From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-z: init at unstable-2021-02-15
Date: Fri, 30 Apr 2021 12:54:03 +0000
Message-ID: <120733.rc623854233@nixpkgs.nixlore.dev>
In-Reply-To: <120733.patch.a690b4e1230d@nixpkgs.nixlore.dev>
References: <120733@nixpkgs.nixlore.dev> <120733.patch.a690b4e1230d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120733#discussion_r623854233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-z/default.nix b/pkgs/shells/zsh/zsh-z/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
