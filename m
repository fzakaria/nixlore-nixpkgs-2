From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Sun, 12 Nov 2023 17:07:17 +0000
Message-ID: <258995.rc1390447713@nixpkgs.nixlore.dev>
In-Reply-To: <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev> <258995.patch.8343b8e59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1390447713
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oreo-cursors-plus/package.nix b/pkgs/by-name/or/oreo-cursors-plus/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitHub,
> +  pkgs,
> +  cursorsConf ? null, # If set to a string, overwrites contents of './cursors.conf'
> +}:
> +with lib;
> +  stdenv.mkDerivation rec {
> +    pname = "oreo-cursors-plus";
> +    version = "1.0.20230604";

```suggestion
    version = "unstable-2023-06-05";
```
This is the usual naming scheme for untagged versions.
