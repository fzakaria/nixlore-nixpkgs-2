From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Tue, 21 Mar 2023 09:12:12 +0000
Message-ID: <222142.rc1143072390@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#discussion_r1143072390
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/lmtx.nix b/pkgs/tools/typesetting/tex/texlive/lmtx.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "texlive-luametatex.bin";
> +  version = "2.10.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "contextgarden";
> +    repo = "luametatex";
> +    # no tags

could you please document how you picked this tag? does it match tlpdb? just so we know how to deal with this in the future
