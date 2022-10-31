From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Mon, 31 Oct 2022 14:06:33 +0000
Message-ID: <198590.rc1009460094@nixpkgs.nixlore.dev>
In-Reply-To: <198590.rc1008945417@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev> <198590.rc1008945417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1009460094
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cubeb/default.nix b/pkgs/development/libraries/cubeb/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, speexdsp
> +, lazyLoad ? true
> +}:
> +
> +let
> +  version = "unstable-2022-10-18";
> +  rev = "27d2a102b0b75d9e49d43bc1ea516233fb87d778";
> +  hash = "sha256-q+uz1dGU4LdlPogL1nwCR/KuOX4Oy3HhMdA6aJylBRk=";

It is uncommon and unnecessary, so this adds as an overhead when trying to understand the code.

I would prefer that this is changed, not merge blocking though.
