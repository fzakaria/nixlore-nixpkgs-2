From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: init at unstable-2022-06-27
Date: Sun, 03 Jul 2022 12:08:16 +0000
Message-ID: <179992.rc912477063@nixpkgs.nixlore.dev>
In-Reply-To: <179992.patch.cf19e96438c4@nixpkgs.nixlore.dev>
References: <179992@nixpkgs.nixlore.dev> <179992.patch.cf19e96438c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179992#discussion_r912477063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, libiconv
> +, xz
> +, perl
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "edgedb";
> +  version = "1.2.0-unstable";

```suggestion
  version = "unstable-2022-06-27";
```
