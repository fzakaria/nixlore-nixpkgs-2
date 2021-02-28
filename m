From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacad: init at 2.3.4
Date: Sun, 28 Feb 2021 10:14:31 +0000
Message-ID: <114618.rc584271876@nixpkgs.nixlore.dev>
In-Reply-To: <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
References: <114618@nixpkgs.nixlore.dev> <114618.patch.38ea3741bc5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114618#discussion_r584271876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sacad/default.nix b/pkgs/tools/misc/sacad/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, python3Packages, jpegoptim, optipng }:
> +
> +with python3Packages;
> +
> +buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
