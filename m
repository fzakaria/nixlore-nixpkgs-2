From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf: 1.17.0 -> 1.18.0, pymupdf: 1.17.6 -> 1.18.0, llpp 32 -> 33
Date: Sun, 08 Nov 2020 21:22:14 +0000
Message-ID: <100441.rc519478787@nixpkgs.nixlore.dev>
In-Reply-To: <100441.rc518724523@nixpkgs.nixlore.dev>
References: <100441@nixpkgs.nixlore.dev> <100441.rc518724523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100441#discussion_r519478787
X-GitHub-Login: wamserma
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

These seemed to be sensible post-release bugfixes that I deemed worth including. At the time of creating this PR, there were only a few patches.
We should not block this PR on the inclusion of further patches or dropping the patches already included, as there is already a RC for 1.18.1 which I prefer to put into a new PR.
