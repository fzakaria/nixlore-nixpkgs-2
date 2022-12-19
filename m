From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 19 Dec 2022 15:04:54 +0000
Message-ID: <205190.rc1052316170@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1052268851@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1052268851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1052316170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -0,0 +1,216 @@
> [...]
> +    subpath.valid "foo/bar"
> +    => true
> +
> +    # Doesn't need to be normalised
> +    subpath.valid "./foo//bar/"
> +    => true
> +  */
> +  subpath.valid = value:

Applied
