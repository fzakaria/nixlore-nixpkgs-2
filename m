From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: init at unstable-2021-05-11
Date: Tue, 27 Dec 2022 16:32:10 +0000
Message-ID: <207839.rc1057776778@nixpkgs.nixlore.dev>
In-Reply-To: <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
References: <207839@nixpkgs.nixlore.dev> <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207839#discussion_r1057776778
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, stdenv
> +, fetchFromGitLab
> +, cmake
> +, extra-cmake-modules

```suggestion
, pkg-config
```
