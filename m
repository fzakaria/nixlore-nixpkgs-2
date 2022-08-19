From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Fri, 19 Aug 2022 22:42:51 +0000
Message-ID: <184768.rc950594841@nixpkgs.nixlore.dev>
In-Reply-To: <184768.r1079405291@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.r1079405291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r950594841
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pista/default.nix b/pkgs/misc/pista/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, rustPlatform, cmake, pkg-config, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pista";
> +  version = "e426ee675844c90bea285b4bc8ec9a2cc5c3b4ef";

```suggestion
  version = "unstable-2021-12-15";
```
