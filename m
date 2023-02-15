From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posteid-seed-extractor: init at unstable-23-02-2022
Date: Wed, 15 Feb 2023 11:18:32 +0000
Message-ID: <216218.rc1106994579@nixpkgs.nixlore.dev>
In-Reply-To: <216218.patch.59d5393967c4@nixpkgs.nixlore.dev>
References: <216218@nixpkgs.nixlore.dev> <216218.patch.59d5393967c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216218#discussion_r1106994579
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/posteid-seed-extractor/default.nix b/pkgs/tools/security/posteid-seed-extractor/default.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "posteid-seed-extractor";
> +  version = "unstable-23-02-2022";

Use the ISO 8601 date format (YYYY-MM-DD)
