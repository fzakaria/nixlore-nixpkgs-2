From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Thu, 15 Jul 2021 19:33:02 +0000
Message-ID: <130196.rc670751068@nixpkgs.nixlore.dev>
In-Reply-To: <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev> <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#discussion_r670751068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edid-decode/default.nix b/pkgs/tools/misc/edid-decode/default.nix
> @@ -1,9 +1,8 @@
> [...]
> -let
> -  version = "2018-12-06";
> -in stdenv.mkDerivation {
> +
> +stdenv.mkDerivation rec {
>    pname = "edid-decode-unstable";
> -  inherit version;
> +  version = "2018-12-06";

```suggestion
  version = "unstable-2018-12-06";
```
