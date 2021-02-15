From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqrs: init at 0.1.1
Date: Mon, 15 Feb 2021 02:02:32 +0000
Message-ID: <113138.rc575906969@nixpkgs.nixlore.dev>
In-Reply-To: <113138.patch.8780e833f8e8@nixpkgs.nixlore.dev>
References: <113138@nixpkgs.nixlore.dev> <113138.patch.8780e833f8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113138#discussion_r575906969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pqrs/default.nix b/pkgs/development/tools/pqrs/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  version = "0.1.1";
> +  pname = "pqrs";

```suggestion
  pname = "pqrs";
  version = "0.1.1";
```
