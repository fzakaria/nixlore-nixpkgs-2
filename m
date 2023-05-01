From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: factor out `meta` attr augmentation for reusability
Date: Mon, 01 May 2023 09:24:00 +0000
Message-ID: <228759.rc1181480631@nixpkgs.nixlore.dev>
In-Reply-To: <228759.patch.2ad68a7d90ba@nixpkgs.nixlore.dev>
References: <228759@nixpkgs.nixlore.dev> <228759.patch.2ad68a7d90ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228759#discussion_r1181480631
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -390,6 +390,48 @@ let
>      # -----
>      else { valid = "yes"; });
>  
> +
> +  commonMeta = { validity, attrs, pos ? null, references ? [ ] }:

Please add some documentation comment about the function
