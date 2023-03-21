From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 09:11:11 +0000
Message-ID: <222142.rc1143071288@nixpkgs.nixlore.dev>
In-Reply-To: <222142.patch.25b380aaa7eb@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev> <222142.patch.25b380aaa7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143071288
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -457,6 +469,8 @@ xdvi = stdenv.mkDerivation {
>    # TODO: it's suspicious that mktexpk generates fonts into ~/.texlive2014
>  };
>  
> +context = callPackage ./lmtx.nix {};

In line with other packages, I supposed we should inline `lmtx.nix`, and avoid `callPackage`.
