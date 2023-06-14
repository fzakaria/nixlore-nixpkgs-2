From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codeberg-cli: Init at 0.3.5
Date: Wed, 14 Jun 2023 21:28:51 +0000
Message-ID: <215987.rc1230189891@nixpkgs.nixlore.dev>
In-Reply-To: <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
References: <215987@nixpkgs.nixlore.dev> <215987.patch.b5daaeea906e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215987#discussion_r1230189891
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, pkg-config
> +, openssl
> +, stdenv
> +, Security
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "codeberg-cli";
> +  version = "v0.3.5";

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
```suggestion
  version = "0.3.5";
```
