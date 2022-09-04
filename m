From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discocss: add discordAlias option
Date: Sun, 04 Sep 2022 12:26:37 +0000
Message-ID: <189164.rc962305477@nixpkgs.nixlore.dev>
In-Reply-To: <189164.patch.2e0daa61b50a@nixpkgs.nixlore.dev>
References: <189164@nixpkgs.nixlore.dev> <189164.patch.2e0daa61b50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189164#discussion_r962305477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/discocss/default.nix b/pkgs/tools/misc/discocss/default.nix
> @@ -1,4 +1,10 @@
> -{ stdenvNoCC, lib, fetchFromGitHub }:
> +{ stdenvNoCC
> +, lib
> +, fetchFromGitHub
> +, discordAlias ? false
> +, discord ? discord

```suggestion
, discord
```
