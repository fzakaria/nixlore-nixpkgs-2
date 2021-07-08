From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Thu, 08 Jul 2021 07:26:40 +0000
Message-ID: <129535.rc665938297@nixpkgs.nixlore.dev>
In-Reply-To: <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev> <129535.patch.5193632430e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#discussion_r665938297
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nat/default.nix b/pkgs/tools/misc/nat/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nat";

Stick to the binary name.  

```suggestion
  pname = "natls";
```
