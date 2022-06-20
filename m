From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aws-sam-cli, aws-sam-translator, and awscli2
Date: Mon, 20 Jun 2022 09:47:04 +0000
Message-ID: <178302.rc901470129@nixpkgs.nixlore.dev>
In-Reply-To: <178302.rc901390341@nixpkgs.nixlore.dev>
References: <178302@nixpkgs.nixlore.dev> <178302.rc901390341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178302#discussion_r901470129
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,6 +67,7 @@ with py.pkgs; buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace setup.cfg \
>        --replace "colorama>=0.2.5,<0.4.4" "colorama" \
> +      --replace "cryptography>=3.3.2,<37.0.0" "cryptography" \

Good point, I've submitted https://github.com/NixOS/nixpkgs/pull/178313 which should be easier to approve.
