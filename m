From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: init at nightly-2023-05-18
Date: Mon, 03 Jul 2023 13:24:01 +0000
Message-ID: <240134.rc1250890879@nixpkgs.nixlore.dev>
In-Reply-To: <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
References: <240134@nixpkgs.nixlore.dev> <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240134#discussion_r1250890879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, fetchFromGitHub, makeBinaryWrapper, odin, lib }:
> +
> +stdenv.mkDerivation {
> +  pname = "ols";
> +  version = "nightly-2023-05-18";

```suggestion
  version = "unstable-2023-05-18";
```
