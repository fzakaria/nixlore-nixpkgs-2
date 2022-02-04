From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.2.0 -> 0.3.0
Date: Fri, 04 Feb 2022 19:45:23 +0000
Message-ID: <158151.rc799764541@nixpkgs.nixlore.dev>
In-Reply-To: <158151.patch.a9c5c63cbc28@nixpkgs.nixlore.dev>
References: <158151@nixpkgs.nixlore.dev> <158151.patch.a9c5c63cbc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158151#discussion_r799764541
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -1,22 +1,40 @@
> -{ stdenv, lib, fetchFromGitLab, rustPlatform, }:
> +{ stdenv, lib, fetchFromGitLab, rustPlatform, pkgs, ... }:

```suggestion
{ stdenv, lib, fetchFromGitLab, rustPlatform, pkgs }:
```

Are the `…` needed for a specific reason?
