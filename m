From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aws-sam-cli, aws-sam-translator, and awscli2
Date: Mon, 20 Jun 2022 12:04:40 +0000
Message-ID: <178302.rc901588593@nixpkgs.nixlore.dev>
In-Reply-To: <178302.rc901390341@nixpkgs.nixlore.dev>
References: <178302@nixpkgs.nixlore.dev> <178302.rc901390341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178302#discussion_r901588593
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,6 +67,7 @@ with py.pkgs; buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace setup.cfg \
>        --replace "colorama>=0.2.5,<0.4.4" "colorama" \
> +      --replace "cryptography>=3.3.2,<37.0.0" "cryptography" \

Miss hydra emails when things just stop working :P

Thanks @lrworth @kirillrdy
