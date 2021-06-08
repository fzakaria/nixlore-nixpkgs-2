From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anup: init at 0.4.0
Date: Tue, 08 Jun 2021 15:59:46 +0000
Message-ID: <126100.rc647583311@nixpkgs.nixlore.dev>
In-Reply-To: <126100.patch.9acd608f7748@nixpkgs.nixlore.dev>
References: <126100@nixpkgs.nixlore.dev> <126100.patch.9acd608f7748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126100#discussion_r647583311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/anup/default.nix b/pkgs/applications/misc/anup/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, rustPlatform, fetchFromGitHub, sqlite, xdg_utils }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "anup";
> +  version = "0.4.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "0.4.0";

  src = fetchFromGitHub {
```
