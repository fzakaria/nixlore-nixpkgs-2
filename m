From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Thu, 01 Jun 2023 21:48:36 +0000
Message-ID: <235454.rc1213717589@nixpkgs.nixlore.dev>
In-Reply-To: <235454.r1456359261@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.r1456359261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1213717589
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/default.nix b/pkgs/development/tools/analysis/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, python310Full

You might prefer using `python310` instead of `python310Full`
```suggestion
, python310
```
