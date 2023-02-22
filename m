From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pysnmp-pyasn1: 1.1.2 -> 1.1.3
Date: Wed, 22 Feb 2023 07:17:28 +0000
Message-ID: <217595.rc1113919983@nixpkgs.nixlore.dev>
In-Reply-To: <217595.rc1113781261@nixpkgs.nixlore.dev>
References: <217595@nixpkgs.nixlore.dev> <217595.rc1113781261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217595#discussion_r1113919983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnmp-pyasn1/default.nix b/pkgs/development/python-modules/pysnmp-pyasn1/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Python ASN.1 encoder and decoder";
>      homepage = "https://github.com/pysnmp/pyasn1";
> +    changelog = "https://github.com/pysnmp/pyasn1/releases/tag/v${version}";

Look up-to-date for me: https://github.com/pysnmp/pyasn1/releases/tag/v1.1.3

[CHANGES.rst](https://github.com/pysnmp/pyasn1/blob/main/CHANGES.rst) is no longer maintained.
