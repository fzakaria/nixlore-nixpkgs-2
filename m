From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:50:49 +0000
Message-ID: <101139.rc510065322@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.f8ab5fcd8d15@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.f8ab5fcd8d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510065322
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1,12 +1,55 @@
> [...]
> +    ;
> +  inherit (lib.strings)
> +    optionalString
> +    ;
> +  inherit (lib)
> +    elem
> +    isAttrs
> +    ;

Import list is correct (checked with the nix-mode in emacs)
