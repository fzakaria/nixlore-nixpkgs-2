From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 13:22:58 +0000
Message-ID: <136637.rc711051546@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711004282@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711004282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711051546
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -      --replace "$newdirs documentation" "$newdirs" \
> -      --replace documentation Solaris
> -
> -    substituteInPlace sea/src/DEF_grammar_lex.l \
> -      --replace "ifndef FLEX_BETA" "if (YY_FLEX_MAJOR_VERSION <= 2) && (YY_FLEX_MINOR_VERSION < 6)"
> -    ./autostuff
> -  '';
> +      --replace "$newdirs documentation" "$newdirs"

The new commits seems to have some issues, I get errors that are unrelated to Nix and related to the code being wrong. I don't think we can use the new commits.
