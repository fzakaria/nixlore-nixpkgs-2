From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aesfix: init at 1.0.1
Date: Tue, 29 Mar 2022 22:10:58 +0000
Message-ID: <166301.rc837950877@nixpkgs.nixlore.dev>
In-Reply-To: <166301.patch.32a8f307ac13@nixpkgs.nixlore.dev>
References: <166301@nixpkgs.nixlore.dev> <166301.patch.32a8f307ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166301#discussion_r837950877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aesfix/default.nix b/pkgs/tools/security/aesfix/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +}:
> +
> +
> +stdenv.mkDerivation rec {

```suggestion
}:

stdenv.mkDerivation rec {
```
