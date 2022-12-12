From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:31:38 +0000
Message-ID: <205190.rc1046296969@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044901122@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044901122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046296969
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  inherit (lib.generators)
> +    toPretty
> +    ;
> +
> +  pretty = toPretty { multiline = false; };
> +
> +  # Returns true if the value is a valid subpath string, otherwise throws an error

Hmm I changed it the other way around at first, but I guess the imperative style is used more throughout `lib`, I'll change it back
