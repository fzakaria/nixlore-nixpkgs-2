From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Thu, 25 Mar 2021 20:35:10 +0000
Message-ID: <117545.rc601821017@nixpkgs.nixlore.dev>
In-Reply-To: <117545.r621554114@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.r621554114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r601821017
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwuify/default.nix b/pkgs/tools/text/uwuify/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, rustPlatform, ... }:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "uwu";
> +  version = "1.0.0";

Judging from the project tags, the appropriate version is `0.1.0` https://github.com/Daniel-Liu-c0deb0t/uwu/tree/v0.1.0.
