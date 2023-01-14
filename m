From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 14 Jan 2023 21:06:14 +0000
Message-ID: <186810.rc1070419901@nixpkgs.nixlore.dev>
In-Reply-To: <186810.patch.ad778449de00@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.patch.ad778449de00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1070419901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-cli/default.nix b/pkgs/tools/networking/swagger-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, buildNpmPackage
> +}:
> +
> +buildNpmPackage rec {
> +
> +  pname = "swagger-cli";

```suggestion
buildNpmPackage rec {
  pname = "swagger-cli";
```
