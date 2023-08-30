From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Wed, 30 Aug 2023 06:55:19 +0000
Message-ID: <245844.rc1309773081@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1304390796@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1304390796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1309773081
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hexbinhex";
> +  version = "unstable-2023-03-31";

I have now created an issue in the original github repository (https://github.com/dj-on-github/hexbinhex/issues/2).
