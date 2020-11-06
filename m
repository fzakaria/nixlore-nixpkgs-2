From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33
Date: Fri, 06 Nov 2020 12:37:15 +0000
Message-ID: <100441.rc518724523@nixpkgs.nixlore.dev>
In-Reply-To: <100441.patch.4a6235fcd6a6@nixpkgs.nixlore.dev>
References: <100441@nixpkgs.nixlore.dev> <100441.patch.4a6235fcd6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100441#discussion_r518724523
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -13,27 +14,43 @@ let
> [...]
>  
>    src = fetchurl {
>      url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
> -    sha256 = "13nl9nrcx2awz9l83mlv2psi1lmn3hdnfwxvwgwiwbxlkjl3zqq0";
> +    sha256 = "0rljl44y8p8hgaqializlyrgpij1wbnrzyp0ll5kcg7w05nylq48";
>    };
>  
>    patches =

Can you comment why you picked these patches? The upstream repo shows a few more patches that were added after the release. It isn't clear (from this discussion & the commit message) why these were picked.
