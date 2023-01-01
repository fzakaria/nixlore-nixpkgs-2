From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awsebcli: fixup, bump termcolor dependecy
Date: Sun, 01 Jan 2023 19:33:49 +0000
Message-ID: <208593.rc1059787998@nixpkgs.nixlore.dev>
In-Reply-To: <208593.patch.30d4864a223d@nixpkgs.nixlore.dev>
References: <208593@nixpkgs.nixlore.dev> <208593.patch.30d4864a223d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208593#discussion_r1059787998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -52,7 +52,7 @@ with localPython.pkgs; buildPythonApplication rec {
>        --replace "botocore>1.23.41,<1.24.0" "botocore>1.23.41,<2" \
>        --replace "pathspec==0.9.0" "pathspec>=0.10.0,<0.11.0" \
>        --replace "colorama>=0.2.5,<0.4.4" "colorama>=0.2.5,<=0.4.6" \
> -      --replace "termcolor == 1.1.0" "termcolor>=2.0.0,<2.1.0"
> +      --replace "termcolor == 1.1.0" "termcolor>=2.0.0,<2.2.0"

Next time just pin it to 3 to make maintenance easier
