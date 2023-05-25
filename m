From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: init at 02-08-2022_unstable
Date: Thu, 25 May 2023 11:34:24 +0000
Message-ID: <233834.rc1205383647@nixpkgs.nixlore.dev>
In-Reply-To: <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
References: <233834@nixpkgs.nixlore.dev> <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233834#discussion_r1205383647
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taco/default.nix b/pkgs/development/libraries/taco/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, python3
> +}:
> +
> +let pyEnv = python3.withPackages (p: with p; [ numpy scipy ]);
> +
> +in stdenv.mkDerivation rec {
> +  pname = "taco";
> +  version = "02-08-2022_unstable";

```suggestion
  version = "unstable-2022-08-02";
```
(according to https://nixos.org/manual/nixpkgs/stable/#sec-package-naming)
