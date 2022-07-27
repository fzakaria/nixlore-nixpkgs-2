From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deploy-rs: init 2022-05-26
Date: Wed, 27 Jul 2022 17:09:38 +0000
Message-ID: <182950.rc931307491@nixpkgs.nixlore.dev>
In-Reply-To: <182950.patch.ddff35d6e92f@nixpkgs.nixlore.dev>
References: <182950@nixpkgs.nixlore.dev> <182950.patch.ddff35d6e92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182950#discussion_r931307491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, CoreServices, SystemConfiguration }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "deploy-rs-unstable";
> +  version = "2022-05-26";

```
  pname = "deploy-rs";
  version = "unstable-2022-05-26";
```
oh, whatever
