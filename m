From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rm-improved: init at 0.13.0
Date: Mon, 19 Jul 2021 14:12:41 +0000
Message-ID: <130641.rc672335195@nixpkgs.nixlore.dev>
In-Reply-To: <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
References: <130641@nixpkgs.nixlore.dev> <130641.patch.0b39735cdddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130641#discussion_r672335195
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rm-improved/default.nix b/pkgs/applications/misc/rm-improved/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, lib }:

```suggestion
{ fetchFromGitHub, rustPlatform, lib }:
```
Per `nixpkgs-hammer`
