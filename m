From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcl2json: init at 0.3.4
Date: Thu, 03 Mar 2022 09:58:53 +0000
Message-ID: <162554.rc818493593@nixpkgs.nixlore.dev>
In-Reply-To: <162554.patch.a4a65127de84@nixpkgs.nixlore.dev>
References: <162554@nixpkgs.nixlore.dev> <162554.patch.a4a65127de84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162554#discussion_r818493593
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hcl2json/default.nix b/pkgs/applications/misc/hcl2json/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "hcl2json";
> +  version = "0.3.3";

Upstream tagged a new version: https://github.com/tmccombs/hcl2json/releases/tag/v0.3.4
