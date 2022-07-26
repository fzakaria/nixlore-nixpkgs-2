From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Tue, 26 Jul 2022 12:19:09 +0000
Message-ID: <143475.rc929893432@nixpkgs.nixlore.dev>
In-Reply-To: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev> <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#discussion_r929893432
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub, getent }:
> +
> +buildGoModule rec {
> +  pname = "otel-cli";
> +  version = "0.0.19";

`0.0.20`
