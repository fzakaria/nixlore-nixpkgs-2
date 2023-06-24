From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: 0.28.0 -> 0.30.1
Date: Sat, 24 Jun 2023 21:38:03 +0000
Message-ID: <237698.rc1240949527@nixpkgs.nixlore.dev>
In-Reply-To: <237698.patch.2ae2b4e4a059@nixpkgs.nixlore.dev>
References: <237698@nixpkgs.nixlore.dev> <237698.patch.2ae2b4e4a059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237698#discussion_r1240949527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -1,81 +1,38 @@
> [...]
> -, pythonSupport ? true
> -, pythonPackages ? null
>  }:
>  
> -assert pythonSupport -> pythonPackages != null;
> -
>  rustPlatform.buildRustPackage rec {
>    pname = "sequoia";

On a second thought, maybe this should be changed to? to `sequoia-sq` or simply `sq`? And maybe the attribute name should be changed as well? @minijackson what do you think?
