From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Thu, 12 Jan 2023 21:57:58 +0000
Message-ID: <209099.rc1068706904@nixpkgs.nixlore.dev>
In-Reply-To: <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.patch.1a2c2846b093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1068706904
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>  
> +  /* Join subpath strings together using `/`, returning a normalised subpath string.
> +
> +    Like `concatStringsSep "/"` but safer, specifically:
> +
> +    - All elements must be valid subpath strings, see `lib.path.subpath.isValid`
> +
> +    - The result gets normalised, see `lib.path.subpath.normalise`

Please add a link to the generated manual section so one can directly navigate to it in the web presentation. Same for `isValid`.
