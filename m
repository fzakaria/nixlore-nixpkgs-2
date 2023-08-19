From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cringify: init at 1.1
Date: Sat, 19 Aug 2023 16:29:23 +0000
Message-ID: <250196.rc1299218094@nixpkgs.nixlore.dev>
In-Reply-To: <250196.rc1299211224@nixpkgs.nixlore.dev>
References: <250196@nixpkgs.nixlore.dev> <250196.rc1299211224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250196#discussion_r1299218094
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/cringify/default.nix b/pkgs/tools/text/cringify/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "cringify";
> +  version = "1.1";

-V had to be patched, as upstream has not updated it
