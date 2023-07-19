From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] botan3: init at 3.1.1
Date: Wed, 19 Jul 2023 09:52:52 +0000
Message-ID: <244212.rc1267844579@nixpkgs.nixlore.dev>
In-Reply-To: <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
References: <244212@nixpkgs.nixlore.dev> <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244212#discussion_r1267844579
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/3.0.nix b/pkgs/development/libraries/botan/3.0.nix
> @@ -0,0 +1,7 @@
> +{ callPackage, fetchpatch, ... } @ args:
> +
> +callPackage ./generic.nix (args // {
> +  baseVersion = "3.1";
> +  revision = "1";
> +  sha256 = "sha256-MMhP6RmTapj+9TMfJGxiqiwOTSCFstRREgf2ogr6Oms=";

```suggestion
  meta.badPlatforms = [ lib.platforms.darwin ];
```
