From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crypto-tracker: init at 0.1.8
Date: Tue, 08 Aug 2023 03:07:19 +0000
Message-ID: <247806.rc1286549935@nixpkgs.nixlore.dev>
In-Reply-To: <247806.patch.cfebc50c3b19@nixpkgs.nixlore.dev>
References: <247806@nixpkgs.nixlore.dev> <247806.patch.cfebc50c3b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247806#discussion_r1286549935
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crypto-tracker/default.nix b/pkgs/tools/misc/crypto-tracker/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "crypto-tracker";
> +  version = "0.1.8";

Also noticed this version number is different from the PR title, either this line in the package definition, or the PR title and commit summary line should be changed to the version.
```nix
  version = "0.1.8";
```
