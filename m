From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] map: init at 0.1.1
Date: Mon, 06 Jun 2022 16:34:37 +0000
Message-ID: <176552.rc890329855@nixpkgs.nixlore.dev>
In-Reply-To: <176552@nixpkgs.nixlore.dev>
References: <176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176552#discussion_r890329855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/map_cmd/default.nix b/pkgs/tools/misc/map_cmd/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "map_cmd";

```suggestion
  pname = "map";
```
