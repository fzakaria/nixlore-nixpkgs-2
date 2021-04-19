From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwmblocks: init at 1.0
Date: Mon, 19 Apr 2021 00:13:51 +0000
Message-ID: <119836.rc615480584@nixpkgs.nixlore.dev>
In-Reply-To: <119836.patch.f48fe5df44e0@nixpkgs.nixlore.dev>
References: <119836@nixpkgs.nixlore.dev> <119836.patch.f48fe5df44e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119836#discussion_r615480584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dwmblocks/default.nix b/pkgs/applications/misc/dwmblocks/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub, libX11, patches ? [ ], writeText, conf ? null }:
> +
> +stdenv.mkDerivation {
> +  name = "dwmblocks";

```suggestion
  pname = "dwmblocks";
  version = "unstable-XXXX-XX-XX";
```

please replace `XXXX-XX-XX` with the date of the commit.
