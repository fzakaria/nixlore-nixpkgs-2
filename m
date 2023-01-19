From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-stocks: init at 1.0.14
Date: Thu, 19 Jan 2023 14:47:39 +0000
Message-ID: <211349.rc1081372272@nixpkgs.nixlore.dev>
In-Reply-To: <211349.patch.3a62853dfe26@nixpkgs.nixlore.dev>
References: <211349@nixpkgs.nixlore.dev> <211349.patch.3a62853dfe26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211349#discussion_r1081372272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-stocks/default.nix b/pkgs/applications/misc/terminal-stocks/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildNpmPackage, fetchFromGitHub, nix-update-script }:
> +
> +buildNpmPackage rec {
> +  pname = "terminal-stocks";
> +  version = "v1.0.14";

```suggestion
  version = "1.0.14";
```
