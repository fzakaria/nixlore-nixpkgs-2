From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] awscli2: 2.5.6 -> 2.7.9
Date: Tue, 28 Jun 2022 03:32:00 +0000
Message-ID: <179393.rc907996340@nixpkgs.nixlore.dev>
In-Reply-To: <179393.patch.2bd1a2604bb6@nixpkgs.nixlore.dev>
References: <179393@nixpkgs.nixlore.dev> <179393.patch.2bd1a2604bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179393#discussion_r907996340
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

This maybe not needed, not sure the actual status in 22.05 branch, but if it compiles, it compiles!
