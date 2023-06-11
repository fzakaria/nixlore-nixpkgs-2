From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipper2: init at 1.2.2
Date: Sun, 11 Jun 2023 23:30:41 +0000
Message-ID: <236964.rc1225956661@nixpkgs.nixlore.dev>
In-Reply-To: <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
References: <236964@nixpkgs.nixlore.dev> <236964.patch.4e676ca6e1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236964#discussion_r1225956661
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipper2/default.nix b/pkgs/development/libraries/clipper2/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Clipper2";

```suggestion
  pname = "clipper2";
```
