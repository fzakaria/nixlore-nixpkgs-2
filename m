From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 17:50:09 +0000
Message-ID: <121490.rc624730982@nixpkgs.nixlore.dev>
In-Reply-To: <121490.rc624729319@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev> <121490.rc624729319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#discussion_r624730982
X-GitHub-Login: Synthetica9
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

How much work would it be to patch out the comment handling?
