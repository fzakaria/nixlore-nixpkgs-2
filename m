From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 01:46:32 +0000
Message-ID: <246115.rc1278478351@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278478351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/default.nix b/pkgs/pkgs-lib/tests/default.nix
> @@ -17,6 +17,7 @@ let
>        jdk11 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk11_headless; };
>        jdk17 = pkgs.callPackage ../formats/java-properties/test { jdk = pkgs.jdk17_headless; };
>      };
> +    libconfig = pkgs.callPackage ../formats/libconfig/tests.nix { };

Apparently you can't `callPackage` something that isn't a package. If only the function was named in a manner to prevent people from calling it on non-packages :smile:
