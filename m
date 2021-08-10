From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: add patches for nix
Date: Tue, 10 Aug 2021 13:24:43 +0000
Message-ID: <133211.rc686015424@nixpkgs.nixlore.dev>
In-Reply-To: <133211.patch.6856e6ecee7e@nixpkgs.nixlore.dev>
References: <133211@nixpkgs.nixlore.dev> <133211.patch.6856e6ecee7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133211#discussion_r686015424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -1,28 +1,53 @@
> [...]
> +  pythonImportsCheck = [ "fitz" ];
> +
>    meta = with lib; {
>      description = "Python bindings for MuPDF's rendering library.";
>      homepage = "https://github.com/pymupdf/PyMuPDF";
> -    maintainers = with maintainers; [ teto ];
> -    license =  licenses.agpl3;
> +    maintainers = with maintainers; [ teto luhuaei ];

Ah, it is your first PR. I didn't look at that. You can drop that change again if you don't want to add yourself to the maintainer list.
