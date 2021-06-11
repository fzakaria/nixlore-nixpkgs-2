From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:20:20 +0000
Message-ID: <113661.rc649899070@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc579324691@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc579324691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649899070
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -35,15 +40,69 @@ rec {
> [...]
>  
> +  /* Get string of the first n parts of a version string.
> +
> +    Example:
> +    - truncate 2 "1.2.3-stuff"
> +      => "1.2"
> +    - truncate 4 "1.2.3-stuff"
> +      => "1.2.3.stuff"

Maybe you should also add a note in the documentation of `truncate` that it doesn't preserve the delimiter type explicitly.
