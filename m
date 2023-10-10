From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arxiv-latex-cleaner: init at v1.0.1
Date: Tue, 10 Oct 2023 04:08:03 +0000
Message-ID: <260105.rc1351367252@nixpkgs.nixlore.dev>
In-Reply-To: <260105.r1666050164@nixpkgs.nixlore.dev>
References: <260105@nixpkgs.nixlore.dev> <260105.r1666050164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260105#discussion_r1351367252
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/arxiv-latex-cleaner/default.nix b/pkgs/tools/misc/arxiv-latex-cleaner/default.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, python3
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "google-research";

This should probably match the name in the PR title.
```suggestion
  pname = "arxiv-latex-cleaner";
```
