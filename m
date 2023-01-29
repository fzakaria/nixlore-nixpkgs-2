From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Sun, 29 Jan 2023 23:54:12 +0000
Message-ID: <119362.rc1090081217@nixpkgs.nixlore.dev>
In-Reply-To: <119362.rc1090059764@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev> <119362.rc1090059764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#discussion_r1090081217
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -283,7 +292,7 @@ in (buildEnv {
>    # Get rid of all log files. They are not needed, but take up space
>    # and render the build unreproducible by their embedded timestamps.
>    ''
> -    find $TEXMFSYSVAR/web2c -name '*.log' -delete
> +    find "$TEXMFSYSVAR"/web2c -name '*.log' -delete

Yeah, that was just linting on my part, I can take it out.
