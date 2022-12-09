From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 23:01:50 +0000
Message-ID: <205190.rc1044901122@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044901122
X-GitHub-Login: fricklerhandwerk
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

I suggest using imperative for describing the actions of a function. It's more concise. These days apparently one can tell ChatGPT to do that kind of rewrite...
