From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-terminal-exec: Init at 75fa03c9df3c96e16223f23b09f4d47e58a51233
Date: Sun, 23 Jul 2023 07:03:10 +0000
Message-ID: <244886.rc1271394362@nixpkgs.nixlore.dev>
In-Reply-To: <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
References: <244886@nixpkgs.nixlore.dev> <244886.patch.9f37bdf2879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244886#discussion_r1271394362
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub, bash }:
> +stdenv.mkDerivation rec {
> +  pname = "xdg-terminal-exec";
> +  version = "0.1.0";

```suggestion
  version = "unstable-2023-05-12";
```
https://nixos.org/manual/nixpkgs/stable/#sec-package-naming
