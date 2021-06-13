From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Sun, 13 Jun 2021 15:20:21 +0000
Message-ID: <126458.rc650540654@nixpkgs.nixlore.dev>
In-Reply-To: <126458.patch.54cd3b840d40@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev> <126458.patch.54cd3b840d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#discussion_r650540654
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -131,6 +131,7 @@ let
>  
>      in if sha512 == "" then
>        # hash stripped from pkgs.nix to save space -> fetch&unpack in a single step
> +      # currently unused as we prefer to keep the sha512 hashes for reproducibility

is this clear enough?
