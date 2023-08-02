From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: fix broken patching
Date: Wed, 02 Aug 2023 19:15:11 +0000
Message-ID: <246838.rc1282318795@nixpkgs.nixlore.dev>
In-Reply-To: <246838.patch.0db4b9956990@nixpkgs.nixlore.dev>
References: <246838@nixpkgs.nixlore.dev> <246838.patch.0db4b9956990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246838#discussion_r1282318795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -78,16 +79,14 @@ stdenv.mkDerivation rec {
>        # e.g., those from the "Effects" menu.
>        python3 = "${python3Env}/bin/python";
>      })
> +    (substituteAll {

Can you please add a comment in here ?

See:
 
- https://github.com/NixOS/nixpkgs/pull/246766
- https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
