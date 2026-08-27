From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.pygmentex: use new bin container instead of buildPythonApplication
Date: Thu, 27 Aug 2026 20:12:01 +0000
Message-ID: <248745.rc3875482479@nixpkgs.nixlore.dev>
In-Reply-To: <248745.rc3867294057@nixpkgs.nixlore.dev>
References: <248745@nixpkgs.nixlore.dev> <248745.rc3867294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248745#discussion_r3875482479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -671,6 +671,7 @@ allPkgLists
>      // {
>        # for backward compatibility
>        latexindent = texlive.pkgs.latexindent;
> +      pygmentex = texlive.pkgs.pigmentex;

We are evaluating all packages for https://search.nuschtos.de in https://github.com/nuschtOS/search
