From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 17:36:42 +0000
Message-ID: <121490.rc624729319@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#discussion_r624729319
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -3,19 +3,19 @@
> [...]
> -     Intended to be used to augment asserts with helpful error messages.
> +    Intended to be used to augment asserts with helpful error messages.
>  
> -     Example:
> -       assertMsg false "nope"
> -       => false
> -       stderr> trace: nope
> +    Example:

Indentation of comments get lost. nixpkgs-fmt probably should ignore comments.
