From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwninit: init at 3.2.0
Date: Mon, 06 Jun 2022 00:32:21 +0000
Message-ID: <176458.rc889758429@nixpkgs.nixlore.dev>
In-Reply-To: <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
References: <176458@nixpkgs.nixlore.dev> <176458.patch.8866bb653dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176458#discussion_r889758429
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwninit/default.nix b/pkgs/development/tools/misc/pwninit/default.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub, lib, rustPlatform, openssl, pkg-config, xz }:
> +
> +let version = "3.2.0";
> +in rustPlatform.buildRustPackage {
> +  pname = "pwninit";
> +  inherit version;

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "pwninit";
  version = "3.2.0";
```
