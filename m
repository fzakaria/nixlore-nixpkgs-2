From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: 1.3.0 -> 1.4.0
Date: Sun, 14 Aug 2022 00:03:27 +0000
Message-ID: <186542.rc945210347@nixpkgs.nixlore.dev>
In-Reply-To: <186542.patch.e4f2c0b0c2c9@nixpkgs.nixlore.dev>
References: <186542@nixpkgs.nixlore.dev> <186542.patch.e4f2c0b0c2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186542#discussion_r945210347
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "hykilpikonna";
> -    rev = version;
> -    sha256 = "sha256-8Mp3MV9HVzXzT/W6F/lD34tT0uOgqyydg31PlR3sMUA=";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-15FeW3yaM7eUJ1O20H/bQquDRAsRWTJMzkzQ5Kv1ezE=";
>    };
>  
>    # TODO: Remove with next release bump since it has been fixed upstream (hykilpikonna/hyfetch@d797a8c)

Lines 14-18 can be removed with this version bump now (not sure how to handle that with r-ryantm though, aside from opening a new PR or having a nixpkgs committer do it)
