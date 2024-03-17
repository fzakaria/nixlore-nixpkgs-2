From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxfetch: init at unstable-2023-07-31
Date: Sun, 17 Mar 2024 23:05:10 +0000
Message-ID: <244297.rc1527636404@nixpkgs.nixlore.dev>
In-Reply-To: <244297.patch.077affc20fc6@nixpkgs.nixlore.dev>
References: <244297@nixpkgs.nixlore.dev> <244297.patch.077affc20fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244297#discussion_r1527636404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maxfetch/package.nix b/pkgs/by-name/ma/maxfetch/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "maxfetch";
> +  version = "20230731";

```suggestion
  version = "unstable-2023-07-31";
```
