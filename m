From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posteid-seed-extractor: init at unstable-23-02-2022
Date: Fri, 17 Feb 2023 09:19:37 +0000
Message-ID: <216218.rc1109504270@nixpkgs.nixlore.dev>
In-Reply-To: <216218.patch.59d5393967c4@nixpkgs.nixlore.dev>
References: <216218@nixpkgs.nixlore.dev> <216218.patch.59d5393967c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216218#discussion_r1109504270
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/posteid-seed-extractor/default.nix b/pkgs/tools/security/posteid-seed-extractor/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "posteid-seed-extractor";
> +  version = "unstable-2022-03-22";

The commit date of 667e299 is 2022-02-23, I think you flipped the digits
