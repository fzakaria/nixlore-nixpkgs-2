From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: init at unstable-2022-08-08
Date: Tue, 15 Aug 2023 16:42:09 +0000
Message-ID: <248478.rc1294862617@nixpkgs.nixlore.dev>
In-Reply-To: <248478.patch.6daee5585d43@nixpkgs.nixlore.dev>
References: <248478@nixpkgs.nixlore.dev> <248478.patch.6daee5585d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248478#discussion_r1294862617
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, substituteAll
> +, ghostscript
> +, pdftk
> +, poppler_utils
> +, coreutils
> +
> +, python3
> +, makeWrapper

`makeWrapper` doesn't seem to be used.
