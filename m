From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpulse2: init at 1.0.5
Date: Mon, 20 Feb 2023 20:43:47 +0000
Message-ID: <217223.rc1112306127@nixpkgs.nixlore.dev>
In-Reply-To: <217223.patch.e588d640718b@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev> <217223.patch.e588d640718b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223#discussion_r1112306127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
> @@ -0,0 +1,68 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, cmake
> +, pkgconfig

```suggestion
, pkg-config
```
