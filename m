From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.magic-trace: init at 1.1.0
Date: Thu, 23 Mar 2023 19:58:21 +0000
Message-ID: <222652.rc1146759753@nixpkgs.nixlore.dev>
In-Reply-To: <222652.patch.1d9610bb9330@nixpkgs.nixlore.dev>
References: <222652@nixpkgs.nixlore.dev> <222652.patch.1d9610bb9330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222652#discussion_r1146759753
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, buildDunePackage, async, cohttp_static_handler
> +, core_unix, owee, ppx_jane, shell }:
> +
> +buildDunePackage rec {
> +  pname = "magic-trace";
> +  version = "v1.1.0";

```suggestion
  version = "1.1.0";
```
