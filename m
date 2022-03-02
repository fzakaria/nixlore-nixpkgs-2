From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gojq: init at 0.12.7
Date: Wed, 02 Mar 2022 14:23:54 +0000
Message-ID: <162301.rc817739273@nixpkgs.nixlore.dev>
In-Reply-To: <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
References: <162301@nixpkgs.nixlore.dev> <162301.patch.94adf26120fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162301#discussion_r817739273
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gojq/default.nix b/pkgs/development/tools/gojq/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub, testVersion, gojq}:
> +
> +buildGoModule rec {
> +  pname = "gojq";
> +  version = "0.12.6";

Please update to 0.12.7 (including commit and PR title)
