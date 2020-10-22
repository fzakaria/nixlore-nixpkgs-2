From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:56:03 +0000
Message-ID: <101139.rc510068386@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510068386
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1,12 +1,62 @@
> [...]
> +    showOption
> +    ;
> +  inherit (lib.strings)
> +    concatMapStringsSep
> +    concatStringsSep
> +    escapeNixString
> +    isCoercibleToString
> +    ;

import lists correct
