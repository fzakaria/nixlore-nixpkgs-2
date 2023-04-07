From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sss-cli: init at 0.1.1
Date: Fri, 07 Apr 2023 10:42:13 +0000
Message-ID: <225134.rc1160618856@nixpkgs.nixlore.dev>
In-Reply-To: <225134.patch.e1370b787925@nixpkgs.nixlore.dev>
References: <225134@nixpkgs.nixlore.dev> <225134.patch.e1370b787925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225134#discussion_r1160618856
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sss-cli/default.nix b/pkgs/tools/security/sss-cli/default.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "sss-cli";
> +  version = "0.1.1";

Looks like the version number doesn't match the one in the commit message/pr title
