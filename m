From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyberpunk-neon: init at unstable-2021-02-02
Date: Sat, 27 Feb 2021 00:51:19 +0000
Message-ID: <114522.rc584004308@nixpkgs.nixlore.dev>
In-Reply-To: <114522.patch.9b5127408a01@nixpkgs.nixlore.dev>
References: <114522@nixpkgs.nixlore.dev> <114522.patch.9b5127408a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114522#discussion_r584004308
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/cyberpunk-neon/default.nix b/pkgs/data/themes/cyberpunk-neon/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +    pname = "cyberpunk-neon";
> +    version = "b4b293c";

```suggestion
    version = "2021-02-02";
```
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
