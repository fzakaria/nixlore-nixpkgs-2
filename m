From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-espflash: init at 1.6.0
Date: Fri, 16 Sep 2022 13:25:12 +0000
Message-ID: <190265.rc973022105@nixpkgs.nixlore.dev>
In-Reply-To: <190265.patch.00639907537d@nixpkgs.nixlore.dev>
References: <190265@nixpkgs.nixlore.dev> <190265.patch.00639907537d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190265#discussion_r973022105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-espflash/default.nix b/pkgs/development/tools/rust/cargo-espflash/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev, stdenv }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev }:
```
