From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.pygmentex: use new bin container instead of buildPythonApplication
Date: Thu, 27 Aug 2026 18:31:13 +0000
Message-ID: <248745.rc3874738901@nixpkgs.nixlore.dev>
In-Reply-To: <248745.rc3867294057@nixpkgs.nixlore.dev>
References: <248745@nixpkgs.nixlore.dev> <248745.rc3867294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248745#discussion_r3874738901
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -671,6 +671,7 @@ allPkgLists
>      // {
>        # for backward compatibility
>        latexindent = texlive.pkgs.latexindent;
> +      pygmentex = texlive.pkgs.pigmentex;

*cough cough cough*. Fixing it as we speak.

What's causing the evaluation of texlive.bin.pygmentex by the way? I added the alias for backward compatibility but I wasn't aware of people using it.
