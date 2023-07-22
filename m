From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.botocore: 1.29.79 -> 1.31.9
Date: Sat, 22 Jul 2023 17:43:30 +0000
Message-ID: <244753.rc1271325208@nixpkgs.nixlore.dev>
In-Reply-To: <244753.rc1271313901@nixpkgs.nixlore.dev>
References: <244753@nixpkgs.nixlore.dev> <244753.rc1271313901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244753#discussion_r1271325208
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -85,6 +58,39 @@ with localPython.pkgs; buildPythonApplication rec {
> [...]
> +    "pathspec"
> +    "PyYAML"
> +    "six"
> +    "termcolor"
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest

good catch, fixed
