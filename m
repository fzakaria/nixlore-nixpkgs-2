From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 17.04 -> 17.05
Date: Mon, 13 Mar 2023 12:23:52 +0000
Message-ID: <217846.rc1133854334@nixpkgs.nixlore.dev>
In-Reply-To: <217846.rc1131256642@nixpkgs.nixlore.dev>
References: <217846@nixpkgs.nixlore.dev> <217846.rc1131256642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217846#discussion_r1133854334
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -22,40 +22,33 @@ stdenv.mkDerivation rec {
>      '';
>    };
>  
> -  # Default makefile is full of impurities on Darwin. The patch doesn't hurt Linux so I'm leaving it unconditional
> -  postPatch = ''

not sure what I did here :upside_down_face: reverted
