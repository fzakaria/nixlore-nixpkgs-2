From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: init at 0.8.3
Date: Sun, 10 Sep 2023 20:29:07 +0000
Message-ID: <241587.rc1320856762@nixpkgs.nixlore.dev>
In-Reply-To: <241587.patch.870cbab262f6@nixpkgs.nixlore.dev>
References: <241587@nixpkgs.nixlore.dev> <241587.patch.870cbab262f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241587#discussion_r1320856762
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lutgen/default.nix b/pkgs/applications/graphics/lutgen/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lutgen-rs";

why not

```suggestion
  pname = "lutgen";
```
