From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbjni: init at 0.3.0
Date: Thu, 21 Jul 2022 22:33:24 +0000
Message-ID: <182286.rc927152065@nixpkgs.nixlore.dev>
In-Reply-To: <182286.patch.0133a19a3498@nixpkgs.nixlore.dev>
References: <182286@nixpkgs.nixlore.dev> <182286.patch.0133a19a3498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182286#discussion_r927152065
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbjni/default.nix b/pkgs/development/libraries/fbjni/default.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, fetchpatch
> +, openjdk

A nitpick.
```suggestion
, jdk
```
